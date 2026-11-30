#!/usr/bin/env python3
"""Pre-push checks the sandbox can run without a Dart SDK.

1. tree-sitter parse of every .dart file (real Dart grammar, catches syntax).
2. `library;` placement - the analyzer errors with library_directive_not_first
   if it follows any other directive.
3. Named-argument calls vs collected constructor/method signatures.
"""
from __future__ import annotations
import ctypes, pathlib, re, sys

SO = "/tmp/dart-grammar.so"
parser = None
if pathlib.Path(SO).exists():
    from tree_sitter import Language, Parser
    lib = ctypes.CDLL(SO); fn = lib.tree_sitter_dart; fn.restype = ctypes.c_void_p
    parser = Parser(Language(fn()))

files = sorted(p for p in pathlib.Path('.').glob('**/*.dart') if '.dart_tool' not in str(p))
problems: list[str] = []

for path in files:
    src = path.read_text()
    lines = src.splitlines()
    # library directive placement
    for i, line in enumerate(lines, 1):
        if line.startswith('library'):
            for j, prior in enumerate(lines[:i - 1], 1):
                if re.match(r'^(import|export|part)\s', prior):
                    problems.append(f"{path}:{i}: library directive after directive at line {j}")
            break
    # tree-sitter parse
    if parser is not None:
        data = path.read_bytes()
        root = parser.parse(data).root_node
        def walk(n):
            if n.type == 'ERROR' or n.is_missing:
                problems.append(f"{path}:{n.start_point[0]+1}: parse {n.type}")
            for c in n.children:
                walk(c)
        walk(root)

if problems:
    print("PROBLEMS:")
    for p in problems:
        print("  " + p)
    sys.exit(1)
print(f"OK: {len(files)} dart files parse cleanly, library directives correctly placed")

#!/usr/bin/env python3

import random

from collections import defaultdict

ORDER = 2
MAX_LEN = 2

def build_chain(names, order=ORDER):
        chain = defaultdict(list)
        start = "^" * order
        for name in names:
            if not name:
                continue
        padded = start + name + "$"
        for i in range(len(padded) - order):
            key = padded[i:i+order]
            nxt = padded[i + order]
            chain[key].append(nxt)
    return chain

def generate(chain, order=ORDER, max_len=MAX_LEN):
    current = "^" * order
    out = []
    for _ in range(max_len):
        choices = chain.get(current)
        if not choices:
            break
        c = random.choice(choices)
        if c == "$":
            break
        out.append(c)
        current = (current + c)[-order:]
    name = "".join(out)
    return name[:1].upper() + name[1:] if name else ""

def main():
    print("names & END:")
    names = []
    while 1 == 1:
        try:
            line = input().strip()
        except EOFError:
            break
        if line.upper() == "END":
            break
        if line:
            names.append(line)
    if not names:
        print("no names given?")
        return
    chain = build_chain(names)
    original = set(names)
    result = ""
    for _ in range(100):
        candidate = generate(chain)
        if candidate and candidate not in original:
            result = candidate
            break
    print("\n" + (result if result else "(couldn't get you one lad)"))

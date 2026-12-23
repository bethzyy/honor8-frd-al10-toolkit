import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
APP = r"<WORKDIR>\UPDATE_B391.app"
with open(APP, "rb") as f:
    head = f.read(4096)
    # find first non-zero
    nz = next((i for i, b in enumerate(head) if b), None)
    print("first non-zero byte at:", nz)
    if nz is not None:
        print("head from there:", head[nz:nz+120])
    # Huawei update.app: magic 0x55 AA 5A A5 LE at offset 0 of each module
    print("u32 LE @0:", hex(struct.unpack("<I", head[:4])[0]))
    # search for the known strings in first 4MB
    f.seek(0); blob = f.read(4 * 1024 * 1024)
    import re
    for s in [b"FRD-AL10C00B391", b"FRD-AL10", b"EMUI", b"2017", b"B391"]:
        i = blob.find(s)
        print(f"  {s!r:22s} at {i}")
    # strings
    found = set(m.group().decode() for m in re.finditer(rb"FRD-[A-Z0-9]{3,12}C?[0-9]*B?[0-9]*", blob))
    print("FRD strings:", sorted(found)[:20])
    f.seek(-1024 * 1024, 2); tail = f.read()
    print("tail non-zero:", sum(1 for b in tail if b), "bytes")

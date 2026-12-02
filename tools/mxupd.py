#!/usr/bin/env python3
"""mxupd.py - ficheros de actualizacion del MSXimus 60K/138K y del MSXnano (.UPD) para MXUPDATE.COM (V3.8 / 2.1.1).

Un .UPD lleva lo que hay que grabar en la flash SPI de la FPGA, por segmentos: el bitstream en 0x000000, el pack de
la BIOS en 0x400000 y, en los "completos", las ondas del OPL4 (YRW801, 2 MB) en 0x500000 (138K: 0x500000 y 0x600000).
MSXnano: el pack en 0x200000 y sin ondas. El bloque de ajustes (0x480000 / 0x580000 / 0x280000: 512 KB detras del
pack) nunca va en un .UPD (la cola de 6 bytes de los packs del nano se quita): lo borra MXUPDATE /R. Se puede hacer uno solo con el
pack (cambiar de idioma o de Nextor en un minuto) o solo con el bitstream.

Formato (little endian):
    0   8   "MXUPD1", 1Ah, 0
    8   16  placa ("console60k", "console138k", "msxnano"), con ceros
    24  16  version ("3.8.0")
    40  16  variante ("nextor214", "nextor3", "nextor214-en", "nextor3-en", o "core" sin pack)
    56  1   numero de segmentos (1..4)
    57  7   ceros
    64  16n segmentos: direccion en la flash, tamano, CRC-32, desplazamiento en el fichero (u32 cada uno)
    ..  4   CRC-32 de todo lo anterior
    datos de cada segmento en su desplazamiento (alineado a 256)
El CRC-32 es el de siempre (zlib, polinomio EDB88320). MXUPDATE comprueba la cabecera y los CRC del fichero ANTES de
borrar nada, y despues relee la flash entera y vuelve a comprobarlos.

Uso:
    python tools/mxupd.py crear -o MSXIMUS.UPD --placa console60k --version 3.8.0 --variante nextor214 \\
        --bitstream msximus.fs --pack pack_bios_msximus.bin [--onda yrw801.bin]
    python tools/mxupd.py info MSXIMUS.UPD
    python tools/mxupd.py publicar --dir <carpeta del servidor> --placa console60k --version 3.8.0 \
        --bitstream msximus.fs --packs <bios-msxnano-msximus>/packs/msximus [--onda yrw801.bin] [--notas "..."]         [--canal beta]
    python tools/mxupd.py publicar --dir <carpeta> --placa console138k --version 3.8.9 \
        --firmware v99=v9990.fs --firmware g3d=geo3d.fs --packs <...>/packs/msximus --onda yrw801.bin [--canal beta]

Los dos firmwares de la 138K (30/11/2026, MXUPDATE 1.7): v99 = V9990 + OPL4 y g3d = V9968 con geo3d + OPL4 (los dos con
SCC, MSX-Audio y MSX-Music). Con --firmware solo hay Nextor 3, en castellano y en ingles: cuatro .UPD (y cuatro
completos), con variantes "v99-nextor3", "v99-nextor3-en", "g3d-nextor3" y "g3d-nextor3-en". MXUPDATE 1.7 los ofrece por
ese prefijo y propone el que hay instalado (mira si responde un V9990 en 63h/64h).
Los dos firmwares del 60K (01/12/2026, MXUPDATE 1.8): v58 = VDP V9958 clasico y v68 = V9968, del mismo arbol
(lanzar_campana.ps1 -V9958 / sin el); MXUPDATE 1.8 propone el instalado mirando el puerto #4 del V9968 (9Ch):
    python tools/mxupd.py publicar --dir <carpeta> --placa console60k --version 3.8.9 \
        --firmware v58=v9958.fs --firmware v68=v9968.fs --packs <...>/packs/msximus --onda yrw801.bin [--canal beta]

publicar deja en <dir>/tang60k/ (tang138k/, msxnano/) los cuatro .UPD (Nextor 2.1.4 / 3 x castellano / ingles) y el
manifiesto.txt que lee MXUPDATE /N (con --canal beta, en <dir>/tang138k/beta/..., lo que lee MXUPDATE 1.6 /B):
    MSXIMUS-UPD 1
    placa=console60k
    version=3.8.0
    notas=...                      (opcional, solo cosas para el usuario)
    imagen=<variante> <fichero> <tamano>
    completa=<variante> <fichero> <tamano>   (con --onda: core + pack + ondas; los que baja MXUPDATE /N /R)
    ondas=<variante> <fichero> <tamano>      (con --onda: solo las ondas del OPL4; MXUPDATE /O, y lo que ofrece /N si las
                                              ondas estan en blanco en la flash; 1.4)
"""
import argparse
import glob
import os
import re
import struct
import sys
import zlib

MAGIA = b"MXUPD1\x1a\x00"
PLACAS = {
    # placa: (IDCODE del chip en el bitstream, limite del bitstream, direccion del pack)
    "console60k": (0x0001481B, 0x400000, 0x400000),
    "console138k": (0x0001081B, 0x500000, 0x500000),        # W25Q64 de 8 MB: pack 0x500000, ondas 0x600000 (17/10/2026)
    "msxnano": (0x0000081B, 0x200000, 0x200000),           # Tang Nano 20K (GW2AR-18C)
}
PACK_TAM = 0x80000
ONDA_OFF = 0x100000             # las ondas van 1 MB detras del pack
ONDA_TAM = 0x200000


def leer_bitstream(ruta):
    d = open(ruta, "rb").read()
    if ruta.lower().endswith(".fs"):
        bits = "".join(l.strip() for l in d.decode("ascii").splitlines() if l.strip() and not l.startswith("//"))
        if len(bits) % 8:
            sys.exit("%s: %d bits, no es un numero entero de bytes" % (ruta, len(bits)))
        d = bytes(int(bits[i:i + 8], 2) for i in range(0, len(bits), 8))
    return d


def idcode(bs):
    i = bs.find(b"\xa5\xc3")
    if i < 0 or bs[i + 2:i + 6] != b"\x06\x00\x00\x00":
        return None
    return struct.unpack(">I", bs[i + 6:i + 10])[0]


def crear(a):
    if a.placa not in PLACAS:
        sys.exit("placa desconocida: %s" % a.placa)
    ident, lim_bs, dir_pack = PLACAS[a.placa]
    segs = []
    if a.bitstream:
        bs = leer_bitstream(a.bitstream)
        if idcode(bs) != ident:
            sys.exit("el bitstream no es de %s (IDCODE %s)" % (a.placa, hex(idcode(bs) or 0)))
        if len(bs) > lim_bs:
            sys.exit("bitstream de %d bytes: no cabe antes de 0x%X" % (len(bs), lim_bs))
        segs.append((0x000000, bs))
    if a.pack:
        pk = open(a.pack, "rb").read()
        if len(pk) == PACK_TAM + 6 and pk[PACK_TAM:PACK_TAM + 2] == b"AB":
            pk = pk[:PACK_TAM]                                  # pack del nano: su cola son los ajustes de fabrica
        if len(pk) > PACK_TAM:
            sys.exit("pack de %d bytes: pisaria los ajustes" % len(pk))
        segs.append((dir_pack, pk))
    if getattr(a, "onda", None):
        if a.placa == "msxnano":
            sys.exit("el MSXnano no tiene ondas del OPL4")
        ond = open(a.onda, "rb").read()
        if len(ond) > ONDA_TAM:
            sys.exit("ondas de %d bytes: mas de 2 MB" % len(ond))
        segs.append((dir_pack + ONDA_OFF, ond))
    if not segs:
        sys.exit("nada que grabar")
    for campo in (a.placa, a.version, a.variante):
        if len(campo.encode()) > 15:
            sys.exit("demasiado largo: %s" % campo)
    cab_len = 64 + 16 * len(segs) + 4
    off = (cab_len + 255) & ~255
    tabla = b""
    datos = []
    for direc, d in segs:
        tabla += struct.pack("<IIII", direc, len(d), zlib.crc32(d) & 0xFFFFFFFF, off)
        datos.append((off, d))
        off = (off + len(d) + 255) & ~255
    cab = (MAGIA + a.placa.encode().ljust(16, b"\0") + a.version.encode().ljust(16, b"\0") +
           a.variante.encode().ljust(16, b"\0") + bytes([len(segs)]) + bytes(7) + tabla)
    cab += struct.pack("<I", zlib.crc32(cab) & 0xFFFFFFFF)
    out = bytearray(cab)
    for o, d in datos:
        out += bytes(o - len(out)) + d
    open(a.o, "wb").write(out)
    info(a.o)


def info(ruta):
    d = open(ruta, "rb").read()
    if d[:8] != MAGIA:
        sys.exit("%s: no es un .UPD" % ruta)
    n = d[56]
    cab = d[:64 + 16 * n]
    ok = struct.unpack("<I", d[64 + 16 * n:68 + 16 * n])[0] == zlib.crc32(cab) & 0xFFFFFFFF
    z = lambda b: b.rstrip(b"\0").decode()   # noqa: E731
    print("%s: %s %s %s, %d bytes, cabecera %s" % (ruta, z(d[8:24]), z(d[24:40]), z(d[40:56]), len(d),
                                                    "bien" if ok else "MAL"))
    todo = ok
    for i in range(n):
        direc, tam, crc, off = struct.unpack("<IIII", d[64 + 16 * i:80 + 16 * i])
        bien = zlib.crc32(d[off:off + tam]) & 0xFFFFFFFF == crc
        todo &= bien
        print("  0x%06X  %8d bytes  CRC %08X  (fichero +0x%X) %s" % (direc, tam, crc, off, "bien" if bien else "MAL"))
    return todo


VARIANTES = [   # variante, carpeta y pack en bios-msxnano-msximus/packs/<msximus|msxnano>, nombre corto
    ("nextor214", "nextor-2.1.4", "pack_bios_%s.bin", "n214_es"),
    ("nextor3", "NEXTOR3", "pack_bios_%s_nextor3.bin", "n3_es"),
    ("nextor214-en", "nextor-2.1.4", "pack_bios_%s_en.bin", "n214_en"),
    ("nextor3-en", "NEXTOR3", "pack_bios_%s_en_nextor3.bin", "n3_en"),
]


def carpeta_n3(packs):
    """03/10/2026: la carpeta de Nextor 3 mas nueva de packs/<maquina> (nextor-3.0.0-beta2...), como hacer_packs.py,
    para no tener que tocar este script con cada beta. Por numero, no por orden de texto (beta10 despues de beta9)."""
    def clave(c):
        m = re.match(r"nextor-3\.(\d+)\.(\d+)(?:-beta(\d+))?$", os.path.basename(c))
        return (int(m.group(1)), int(m.group(2)), int(m.group(3)) if m.group(3) else 999) if m else (-1, -1, -1)
    cands = [c for c in glob.glob(os.path.join(packs, "nextor-3*")) if os.path.isdir(c) and clave(c)[0] >= 0]
    if not cands:
        sys.exit("no hay carpeta nextor-3* en " + packs)
    return os.path.basename(max(cands, key=clave))
CARPETAS = {"console60k": "tang60k", "console138k": "tang138k", "msxnano": "msxnano"}   # en el servidor
# los dos firmwares de cada placa (MXUPDATE los reconoce por el prefijo de la variante): 138K V9990 / V9968 con geo3d
# (1.7) y 60K V9958 / V9968 / V9968 con geo3d sin OPL4 (1.8)
FIRMWARES = {"console138k": ("v99", "g3d"), "console60k": ("v58", "v68", "g3d")}   # 60K g3d = V9968 con geo3d, sin OPL4


def publicar(a):
    dst = os.path.join(a.dir, CARPETAS[a.placa])
    if a.canal == "beta":                                       # 30/11/2026: <placa>/beta/, lo que baja MXUPDATE 1.6 /B
        dst = os.path.join(dst, "beta")
    maq = "msxnano" if a.placa == "msxnano" else "msximus"
    os.makedirs(dst, exist_ok=True)
    if a.notas and len(a.notas) > 60:
        sys.exit("notas de mas de 60 caracteres")
    man = ["MSXIMUS-UPD 1", "placa=" + a.placa, "version=" + a.version]
    if a.notas:
        man.append("notas=" + a.notas)
    n3 = carpeta_n3(a.packs)
    print("Nextor 3:", n3)
    # (prefijo del firmware o "", bitstream, variante, carpeta, pack, nombre corto); con --firmware: solo Nextor 3
    if a.firmware:
        if a.placa not in FIRMWARES or a.bitstream:
            sys.exit("--firmware es solo para la console138k y la console60k, y sin --bitstream")
        fws = []
        for f in a.firmware:
            fw, _, bs = f.partition("=")
            if fw not in FIRMWARES[a.placa] or not bs:
                sys.exit("--firmware %s: tiene que ser %s=<bitstream>" % (f, "|".join(FIRMWARES[a.placa])))
            fws.append((fw, bs))
        if len(set(fw for fw, _ in fws)) != len(fws):
            sys.exit("--firmware repetido")
        lista = [(fw, bs, fw + "-" + var, carpeta, pack, fw + "_" + corto)
                 for fw, bs in fws for var, carpeta, pack, corto in VARIANTES if var.startswith("nextor3")]
    elif a.bitstream:
        lista = [("", a.bitstream, var, carpeta, pack, corto) for var, carpeta, pack, corto in VARIANTES]
    else:
        sys.exit("hace falta --bitstream o --firmware")
    if len(lista) > 8:
        sys.exit("MXUPDATE 1.8 lee como mucho ocho imagenes por placa (la 1.7, cuatro)")
    for fw, bs, var, carpeta, pack, corto in lista:
        carpeta = n3 if carpeta == "NEXTOR3" else carpeta
        nombre = "%s_%s.upd" % (a.version.replace(".", ""), corto)
        a2 = argparse.Namespace(o=os.path.join(dst, nombre), placa=a.placa, version=a.version, variante=var,
                                bitstream=bs, pack=os.path.join(a.packs, carpeta, pack % maq), onda=None)
        crear(a2)
        man.append("imagen=%s %s %d" % (var, nombre, os.path.getsize(a2.o)))
    if a.onda:                                                  # las ondas solas, para MXUPDATE /O (y la oferta de /N)
        nombre = "%s_ondas.upd" % a.version.replace(".", "")
        a2 = argparse.Namespace(o=os.path.join(dst, nombre), placa=a.placa, version=a.version, variante="ondas",
                                bitstream=None, pack=None, onda=a.onda)
        crear(a2)
        man.append("ondas=ondas %s %d" % (nombre, os.path.getsize(a2.o)))
    if a.onda:                                                  # los completos, para MXUPDATE /N /R
        for fw, bs, var, carpeta, pack, corto in lista:
            carpeta = n3 if carpeta == "NEXTOR3" else carpeta
            nombre = "%s_%s_full.upd" % (a.version.replace(".", ""), corto)
            a2 = argparse.Namespace(o=os.path.join(dst, nombre), placa=a.placa, version=a.version, variante=var,
                                    bitstream=bs, pack=os.path.join(a.packs, carpeta, pack % maq), onda=a.onda)
            crear(a2)
            man.append("completa=%s %s %d" % (var, nombre, os.path.getsize(a2.o)))
    open(os.path.join(dst, "manifiesto.txt"), "w", newline="\n").write("\n".join(man) + "\n")
    print("manifiesto:", os.path.join(dst, "manifiesto.txt"))


def main():
    p = argparse.ArgumentParser()
    s = p.add_subparsers(dest="orden", required=True)
    c = s.add_parser("crear")
    c.add_argument("-o", required=True)
    c.add_argument("--placa", required=True)
    c.add_argument("--version", required=True)
    c.add_argument("--variante", required=True)
    c.add_argument("--bitstream")
    c.add_argument("--pack")
    c.add_argument("--onda")
    i = s.add_parser("info")
    i.add_argument("fichero")
    u = s.add_parser("publicar")
    u.add_argument("--dir", required=True)
    u.add_argument("--placa", required=True)
    u.add_argument("--version", required=True)
    u.add_argument("--bitstream")
    u.add_argument("--firmware", action="append",
                   help="138K: v99=/g3d=<bitstream>; 60K: v58=/v68=<bitstream> (solo Nextor 3)")
    u.add_argument("--packs", required=True)
    u.add_argument("--onda")
    u.add_argument("--notas")
    u.add_argument("--canal", choices=("estable", "beta"), default="estable")
    a = p.parse_args()
    if a.orden == "crear":
        crear(a)
    elif a.orden == "publicar":
        publicar(a)
    else:
        sys.exit(0 if info(a.fichero) else 1)


if __name__ == "__main__":
    main()

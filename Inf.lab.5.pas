num = float(input())

if num >= 0:
    sign = 0
else:
    sign = 1
    num = -num

if num == 0:
    print(sign, "00000", "0000000000")
    exit()

intp = int(num)
fracp = num - intp

bi_int = bin(intp)[2:] if intp > 0 else ""
bi_frac = ""
while fracp > 0 and len(bi_int) + len(bi_frac) <= 45:
    fracp *= 2
    bit = int(fracp)
    bi_frac += str(bit)
    fracp -= bit

if bi_int != "":
    p = len(bi_int) - 1
    mantis_raw = bi_int[1:] + bi_frac
else:
    first_one = bi_frac.find("1")
    p = -(first_one + 1)
    mantis_raw = bi_frac[first_one + 1:]

if p < -14:
    E = 0
    bits = bi_frac[14:]
else:
    E = p + 15
    bits = mantis_raw

bits = bits.ljust(11, "0")
mantis = bits[:10]
if bits[10] == "1":
    val = int(mantis, 2) + 1
    if val == 1024:
        mantis = "0000000000"
        E += 1
    else:
        mantis = bin(val)[2:].zfill(10)

if E >= 31:
    exp = "11111"
    mantis = "0000000000"
else:
    exp = bin(E)[2:].zfill(5)

print(sign, exp, mantis)

---

num, n, m = map(float, input().split())
n = int(n)
m = int(m)
k = n - 1 - m

sign = 0 if num >= 0 else 1
num = abs(num)

if num == 0:
    print(f"{sign} {'0' * m} {'0' * k}")
    exit()

intp = int(num)
fracp = num - intp

bi_int = bin(intp)[2:] if intp > 0 else ""
bi_frac = ""

while fracp > 0 and len(bi_int) + len(bi_frac) <= m + 100:
    fracp *= 2
    bit = int(fracp)
    bi_frac += str(bit)
    fracp -= bit

if bi_int != "":
    p = len(bi_int)
    mantis_raw = bi_int + bi_frac
else:
    first_one = bi_frac.find("1")
    p = -first_one
    mantis_raw = bi_frac[first_one:]

mantis = mantis_raw.ljust(m, "0")[:m]

if p >= 0:
    exp_bits = bin(p)[2:].zfill(k)
else:
    exp_bits = bin((1 << k) + p)[2:]

print(f"{sign} {mantis} {exp_bits}")

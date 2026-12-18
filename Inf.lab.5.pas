num = float(input())

if num >= 0:
    sign = 0
else:
    sign = 1
    num = -num

if num == 0:
    print(str(sign) + "0" * 15)
    exit()

intp = int(num)
fracp = num - intp

bi_int = bin(intp)[2:] if intp > 0 else ""
bi_frac = ""
while fracp > 0 and len(bi_int) + len(bi_frac) <= 30:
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

E = p + 15
exp = bin(E)[2:].zfill(5)
mantis = mantis_raw.ljust(10, "0")[:10]

print(str(sign) + exp + mantis)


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

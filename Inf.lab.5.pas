num = float(input())

if num >= 0:
    sign = 0
else:
    sign = 1
    num = -num

intp = int(num)
fracp = num - intp

bi_int = bin(intp)[2:]
bi_frac = ""
while fracp > 0:
    fracp *= 2
    bit = int(fracp)
    bi_frac += str(bit)
    fracp -= bit

bi_num = float(str(bi_int) + '.' + bi_frac)

p = 0
while bi_num < 1:
    bi_num *= 10
    p -= 1
while bi_num >= 2:
    bi_num /= 10
    p += 1 

E = p + 15
exp = bin(E)[2:].zfill(5)
mantis = str(bi_num)[2:].ljust(10, "0")[:10]

print(str(sign) + exp + mantis)

---

num, n, m = map(float, input().split())
n = int(n)
m = int(m)
k = n - 1 - m

if num >= 0:
    sign = 0
else:
    sign = 1
    num = -num

intp = int(num)
fracp = num - intp

bi_int = bin(intp)[2:]
bi_frac = ""
while fracp > 0:
    fracp *= 2
    bit = int(fracp)
    bi_frac += str(bit)
    fracp -= bit

bi_num = float(str(bi_int) + '.' + bi_frac)

p = 0
while bi_num < 0.1:
    bi_num *= 10
    p -= 1
while bi_num >= 1:
    bi_num /= 10
    p += 1

if p >= 0:
    p_sign = "0"
else:
    p_sign = "1"
    p = -p

exp_bits = p_sign + bin(p)[2:].zfill(k - 1)
mantis = str(bi_num)[2:].ljust(m, "0")[:m]

print(f"{sign} {mantis} {exp_bits}")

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

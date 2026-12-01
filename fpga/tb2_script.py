q = 1
for i in range(8):
	print(f"lfsr = {q:08x}")
	fb = ((q>>31) ^ (q>>21) ^ (q >> 1) ^ q) & 1;
	q = ((q << 1 | fb) & 0xFFFFFFFF)


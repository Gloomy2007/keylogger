import msvcrt
log = []
e = 0

while True:
    letter = msvcrt.getwch()
    log.append(letter)
    e = e + 1
    if e == 10:
        break

print(log)

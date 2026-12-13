path = "C:/Users/68725/Documents/testhello.txt" 
all_words = []

with open("C:/Users/68725/Documents/testhello.txt",) as file:
    for line in file:
        words = line.strip().split()
        all_words.extend(words[0])

print(all_words)
print(words)
         
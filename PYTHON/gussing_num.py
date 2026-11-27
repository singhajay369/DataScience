import random

random.randint(1, 100)
jackpot = random.randint(1, 100)
guess = int(input("Enter a number: "))
count = 1
while guess != jackpot:
    if guess < jackpot:
        print("tuj s na ho paega , bada soch, jese mera,  bigger number")
    else:
        print("tuj s na ho paega, chota soch, jese tera, small number")
    guess = int(input("Enter a number: "))
    count += 1

print("ban gaya carorepati")
print(f"tujy is m bhi attempt lagenge 🤣 vo bhi {count}")


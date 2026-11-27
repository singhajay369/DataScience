pin = input("Enter PIN: ")

if pin == "1234":
    print("Welcome Ajay!")
    balance = 5000

    while True:  # Infinite Loop (Menu baar-baar aayega)

        print("\n--- ATM MENU ---")
        print("1. Check Balance")
        print("2. Withdraw Money")
        print("3. Exit")

        # Q1: Input
        choice = input("Enter your choice (1/2/3): ")

        if choice == "1":
            print(f"💰 Your Balance is: Rs {balance}")

        # Q2: elif (Dusra option check)
        elif choice == "2":
            amount = int(input("Enter amount to withdraw: "))

            if amount <= balance:
                balance = balance - amount
                print(f"✅ Withdrawal Successful! Remaining Balance: Rs {balance}")
            else:
                print("❌ Insufficient Balance! Garib aadmi! Paise nahi hain.")

        # Q2: elif (Teesra option check)
        elif choice == "3":
            print("👋 Thank you for using Ajay ATM.")
            # Q3: Loop Todna
            break

        else:
            print("🚫 Invalid Choice! Try again.")

else:
    print("❌ Wrong PIN. Card Blocked.")

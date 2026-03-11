import os
db_path = 'expenses.db'
with open(db_path, 'r') as f:
    content = f.read().strip()
if content.endswith(']'):
    content = content[:-1]
new_items = ',Expense {expenseId = 14, title = "Grocery", amount = 450.0, category = Food, date = Date {year = 2026, month = 3, day = 10}, tags = ["home"], isFavorite = True, notes = "Weekly veggies", paymentMethod = "UPI"},Expense {expenseId = 15, title = "Gym", amount = 1500.0, category = Health, date = Date {year = 2026, month = 3, day = 11}, tags = ["fitness"], isFavorite = False, notes = "Monthly fee", paymentMethod = "Card"},Expense {expenseId = 16, title = "Uber", amount = 220.0, category = Transport, date = Date {year = 2026, month = 3, day = 11}, tags = [], isFavorite = False, notes = "", paymentMethod = "UPI"},Expense {expenseId = 17, title = "Dinner", amount = 850.0, category = Food, date = Date {year = 2026, month = 3, day = 12}, tags = ["outing"], isFavorite = True, notes = "With friends", paymentMethod = "Net Banking"},Expense {expenseId = 18, title = "Movie", amount = 400.0, category = Entertainment, date = Date {year = 2026, month = 3, day = 12}, tags = ["weekend"], isFavorite = False, notes = "", paymentMethod = "UPI"}]'
with open(db_path, 'w') as f:
    f.write(content + new_items)
print("Added successfully!")

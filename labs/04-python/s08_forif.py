orders = [
    {"order_id": 1001, "customer_id": "C001", "category": "Electronics", "amount": 590,  "status": "completed"},
    {"order_id": 1002, "customer_id": "C002", "category": "Grocery",     "amount": 450,  "status": "completed"},
    {"order_id": 1003, "customer_id": "C003", "category": "Electronics", "amount": 190,  "status": "cancelled"},
    {"order_id": 1005, "customer_id": "C004", "category": "Electronics", "amount": 2890, "status": "completed"},
    {"order_id": 1006, "customer_id": None,   "category": "Grocery",     "amount": 120,  "status": "completed"},
    {"order_id": 1008, "customer_id": "C005", "category": "Grocery",     "amount": 450,  "status": "refunded"},
]

completed_count = 0                         # ① ตั้งตัวนับไว้ "ก่อน" loop
for order in orders:                        # ② วนทีละ dict: รอบแรก order = แถว 1001, รอบสอง = 1002 ...
    if order["status"] == "completed":      # ③ = WHERE
        completed_count += 1                # ④ += 1 คือบวกเพิ่ม 1
print(f"completed orders: {completed_count}")    # ⑤ print "หลัง" loop (ไม่มีย่อหน้า)

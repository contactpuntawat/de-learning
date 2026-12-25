orders = [
    {"order_id": 1001, "customer_id": "C001", "category": "Electronics", "amount": 590,  "status": "completed"},
    {"order_id": 1002, "customer_id": "C002", "category": "Grocery",     "amount": 450,  "status": "completed"},
    {"order_id": 1003, "customer_id": "C003", "category": "Electronics", "amount": 190,  "status": "cancelled"},
    {"order_id": 1005, "customer_id": "C004", "category": "Electronics", "amount": 2890, "status": "completed"},
    {"order_id": 1006, "customer_id": None,   "category": "Grocery",     "amount": 120,  "status": "completed"},
    {"order_id": 1008, "customer_id": "C005", "category": "Grocery",     "amount": 450,  "status": "refunded"},
]

first = orders[0]
print(first["amount"])                  # → 590
print(first.get("discount"))            # key ไม่มี → ได้ None (ไม่ error)
print(first.get("discount", 0))         # key ไม่มี → ได้ค่า default ที่กำหนด → 0
# print(first["discount"])              # ← ถ้าเอา # ออกแล้วรัน: KeyError โปรแกรมพัง

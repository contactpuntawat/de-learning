orders = [
    {"order_id": 1001, "customer_id": "C001", "category": "Electronics", "amount": 590,  "status": "completed"},
    {"order_id": 1002, "customer_id": "C002", "category": "Grocery",     "amount": 450,  "status": "completed"},
    {"order_id": 1003, "customer_id": "C003", "category": "Electronics", "amount": 190,  "status": "cancelled"},
    {"order_id": 1005, "customer_id": "C004", "category": "Electronics", "amount": 2890, "status": "completed"},
    {"order_id": 1006, "customer_id": None,   "category": "Grocery",     "amount": 120,  "status": "completed"},
    {"order_id": 1008, "customer_id": "C005", "category": "Grocery",     "amount": 450,  "status": "refunded"},
]

amount_by_status = {}                                       # dict ว่าง = ยังไม่มีถังเลย
for order in orders:
    status = order["status"]
    amount_by_status[status] = amount_by_status.get(status, 0) + order["amount"]
    #                          ^ ถังนี้มีอยู่แล้ว → ได้ค่าเดิม / ยังไม่มี → ได้ 0 แล้วบวกเพิ่ม
print(amount_by_status)

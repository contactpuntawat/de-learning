orders = [
    {"order_id": 1001, "customer_id": "C001", "category": "Electronics", "amount": 590,  "status": "completed"},
    {"order_id": 1002, "customer_id": "C002", "category": "Grocery",     "amount": 450,  "status": "completed"},
    {"order_id": 1003, "customer_id": "C003", "category": "Electronics", "amount": 190,  "status": "cancelled"},
    {"order_id": 1005, "customer_id": "C004", "category": "Electronics", "amount": 2890, "status": "completed"},
    {"order_id": 1006, "customer_id": None,   "category": "Grocery",     "amount": 120,  "status": "completed"},
    {"order_id": 1008, "customer_id": "C005", "category": "Grocery",     "amount": 450,  "status": "refunded"},
]

#print(len(orders))
#print(orders[0])
#print(orders[-1])

#first = orders[0]
#print(first["amount"])                  # → 590
#print(first.get("discount"))            # key ไม่มี → ได้ None (ไม่ error)
#print(first.get("discount", 0))         # key ไม่มี → ได้ค่า default ที่กำหนด → 0
 # print(first["discount"])               # ← ถ้าเอา # ออกแล้วรัน: KeyError โปรแกรมพัง

#1
amount_completed = 0
for order in orders:
	if order["status"] == "completed":
		amount = order["amount"]
		amount_completed += amount

print(amount_completed)

#2
order_by_category = {}
for order in orders:
	category = order["category"]
	order_by_category[category] = order_by_category.get(category, 0) + 1

print(order_by_category)

#3
bad_ids = []
for order in orders:
        if order["customer_id"] is None:
                bad_ids.append(order["order_id"])

print(bad_ids)

#4
def total_completed(orders):            # def = ประกาศ function, orders = parameter (ช่องรับ input)
    total = 0
    for order in orders:
        if order["status"] == "completed":
            total += order["amount"]
    return total                        # return = ส่งผลลัพธ์ออกไปให้คนที่เรียก

result = total_completed(orders)        # เรียกใช้: ส่ง orders เข้าไป แล้วเก็บผลไว้ใน result
print(result)                           # ✓ 4050

#5
def show_total(orders):
    print(total_completed(orders))      # แค่แสดงบนจอ ไม่ได้ส่งค่ากลับไปให้ใคร

x = show_total(orders)                  # บนจอจะขึ้น 4050
print(x)                                # แต่ x ได้ ??? ← ทายก่อนรัน

#6
def total_by_status(orders, status="completed"):    # ถ้าไม่ส่ง status มา จะใช้ "completed"
    total = 0
    for order in orders:
        if order["status"] == status:
            total += order["amount"]
    return total

print(total_by_status(orders))                      # ✓ 4050 (ใช้ค่า default)
print(total_by_status(orders, "cancelled"))         # ✓ 190

#7
LOG_PATH = "labs/02-cli/logs/daily_sales.log"

line_count = 0
with open(LOG_PATH) as f:               # เปิดไฟล์ แล้วเรียกว่า f / with = พอจบบล็อกจะปิดไฟล์ให้เอง
    for line in f:                      # วนทีละบรรทัด (เหมือน for order in orders)
        line_count += 1
print(line_count)                       # ✓ 20 (เท่ากับที่ wc -l ได้)

with open(LOG_PATH) as f:
    for line in f:
        if "WARN" in line:              # "คำ" in ข้อความ = ข้อความนี้มีคำนี้อยู่ไหม (เหมือน grep)
            print(line.strip())         # .strip() = ตัด \n (ขึ้นบรรทัดใหม่) ที่ติดมาท้ายบรรทัดออก

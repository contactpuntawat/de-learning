def count_errors(path):
    count = 0
    with open(path) as f:
        for line in f:
            if "ERROR" in line:
                count += 1
    return count

print(count_errors("labs/02-cli/logs/daily_sales.log"))

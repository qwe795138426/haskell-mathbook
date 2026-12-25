import random

population_size = int(input("输入总体数："))
sample_size = int(input("输入样本容量："))
if not 0 <= sample_size <= population_size:
    raise SystemExit("样本容量必须在 0 和总体数之间")

print(random.sample(range(population_size), sample_size))
input("按下回车键以离开")

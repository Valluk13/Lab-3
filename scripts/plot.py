import csv
import os
import matplotlib.pyplot as plt

os.makedirs("plots", exist_ok=True)

n_list = []
ins_list = []
mrg_list = []

with open("results.csv", "r", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    for row in reader:
        n_list.append(int(row["n"]))
        ins_list.append(float(row["insertion_ms"]))
        mrg_list.append(float(row["merge_ms"]))

plt.figure(figsize=(8, 5))
plt.plot(n_list, ins_list, marker="o", label="Прямое включение")
plt.plot(n_list, mrg_list, marker="o", label="Сортировка слиянием")
plt.title("Сравнение скорости сортировок стека")
plt.xlabel("Количество элементов (n)")
plt.ylabel("Время (мс)")
plt.grid(True)
plt.legend()
plt.savefig("plots/comparison.png", dpi=150)
plt.close()

print("График сохранён в plots/comparison.png")



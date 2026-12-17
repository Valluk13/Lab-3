import os 
import random 


os.makedirs("tests", exist_ok=True) 
rng = random.Random(42) 

sizes = [100, 500, 1000, 2000, 4000, 6000, 8000, 10000] 
for n in sizes:
    nums = [str(rng.randint(-100_000, 100_000)) for _ in range(n)]
    path = os.path.join("tests", f"test_{n}.txt")
    with open(path, "w", encoding="utf-8", newline="\n") as file:
        file.write(" ".join(nums) + "\n") 
    print(f"Создан {path} ({n} чисел)")
    
    

import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Генерация случайного имени файла
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
output_file = f'/workspace/{random_name}.png'

# Создание случайных данных
np.random.seed(42)  # Для воспроизводимости
x = np.random.randn(50)
y = np.random.randn(50)

# Построение диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue')
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True)
plt.savefig(output_file)
plt.close()

print(f'Scatter plot saved to: {output_file}')
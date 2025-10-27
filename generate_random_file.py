import random
import string
import os

# Генерируем случайное имя файла
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Создаем файл с функцией
with open('/workspace/' + random_name, 'w', encoding='utf-8') as f:
    f.write('def hello_world():\n    print("Привет, мир!")\n\n# Вызов функции для демонстрации\nhello_world()\n')

print(f"Файл создан: {random_name}")
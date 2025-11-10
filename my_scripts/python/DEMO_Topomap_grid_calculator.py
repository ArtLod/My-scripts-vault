# Скрипт для определения разграфки топокарт для масштаба 1:000 000
import tkinter as tk
from tkinter import messagebox

def calculate_angles():
    input_string = entry.get()

    latitude_mapping = {
        'A': 0, 'B': 4, 'C': 8, 'D': 12, 'E': 16, 'F': 20, 'G': 24,
        'H': 28, 'I': 32, 'J': 36, 'K': 40, 'L': 44, 'M': 48,
        'N': 52, 'O': 56, 'P': 60, 'Q': 64, 'R': 68, 'S': 72,
        'T': 76, 'U': 80, 'V': 84
    }

    try:
        letter, number = input_string.split('-')
        number = int(number)
    except ValueError:
        messagebox.showerror("Ошибка", "Некорректный ввод. Формат должен быть вида 'Буква-Число'.")
        return

    if letter not in latitude_mapping or number < 1 or number > 60:
        messagebox.showerror("Ошибка", "Некорректный ввод. Буква должна быть от A до V, а число - от 1 до 60.")
        return

    latitude_left_bottom = latitude_mapping[letter]
    latitude_right_bottom = latitude_left_bottom + 4
    longitude_left_bottom = 180 - (number * 6)
    longitude_right_bottom = longitude_left_bottom + 6

    output = (f"Левый нижний угол: {latitude_left_bottom}° N, {abs(longitude_left_bottom)}° W\n"
              f"Правый нижний угол: {latitude_right_bottom}° N, {abs(longitude_left_bottom)}° W\n"
              f"Левый верхний угол: {latitude_left_bottom}° N, {abs(longitude_right_bottom)}° E\n"
              f"Правый верхний угол: {latitude_right_bottom}° N, {abs(longitude_right_bottom)}° E")

    # Показываем результат и кнопку копирования
    result_label.config(text=output)
    copy_button.config(state="normal")

    # Сохраняем результат для последующего копирования
    root.clipboard_clear()
    root.clipboard_append(output)
    root.update()  # Очищает буфер обмена и добавляет туда текст


def copy_to_clipboard():
    # Копируем текст результата в буфер обмена
    root.clipboard_clear()
    root.clipboard_append(result_label.cget("text"))
    root.update()  # Обновляет буфер обмена
    messagebox.showinfo("Скопировано", "Результат скопирован в буфер обмена")


# Создаем главное окно
root = tk.Tk()
root.title("Разграфка топокарт")

# Создаем метку и поле ввода
label = tk.Label(root, text="Введите разграфку (Пример: M-35):")
label.pack(padx=10, pady=10)

entry = tk.Entry(root)
entry.pack(padx=10, pady=10)

# Создаем кнопку для запуска расчета
calculate_button = tk.Button(root, text="Рассчитать", command=calculate_angles)
calculate_button.pack(padx=10, pady=10)

# Метка для отображения результата
result_label = tk.Label(root, text="", justify="left")
result_label.pack(padx=10, pady=10)

# Кнопка для копирования результата в буфер обмена
copy_button = tk.Button(root, text="Скопировать результат", command=copy_to_clipboard, state="disabled")
copy_button.pack(padx=10, pady=10)

# Запускаем главный цикл
root.mainloop()

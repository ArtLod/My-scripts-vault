#!/usr/bin/env python3

#Консольная версия калькулятора разграфки топографических карт

def calculate_angles_cli(input_string):
    """
    Расчет координат для разграфки карт
    """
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
        return "Ошибка: Некорректный формат. Используйте 'Буква-Число'"

    if letter not in latitude_mapping:
        return "Ошибка: Буква должна быть от A до V"
    if number < 1 or number > 60:
        return "Ошибка: Число должно быть от 1 до 60"

    latitude_left_bottom = latitude_mapping[letter]
    latitude_right_bottom = latitude_left_bottom + 4
    longitude_left_bottom = 180 - (number * 6)
    longitude_right_bottom = longitude_left_bottom + 6

    output = (f"Разграфка: {input_string}\n"
              f"Левый нижний угол: {latitude_left_bottom}° N, {abs(longitude_left_bottom)}° W\n"
              f"Правый нижний угол: {latitude_right_bottom}° N, {abs(longitude_left_bottom)}° W\n"
              f"Левый верхний угол: {latitude_left_bottom}° N, {abs(longitude_right_bottom)}° E\n"
              f"Правый верхний угол: {latitude_right_bottom}° N, {abs(longitude_right_bottom)}° E")

    return output

def main():
    print("=== Калькулятор разграфки топокарт 1:1,000,000 ===")
    print("Формат ввода: Буква-Число (Пример: M-35)")
    print("Буквы: A-V, Числа: 1-60")
    print("Для выхода введите 'quit'")

    while True:
        user_input = input("\nВведите разграфку: ").strip().upper()

        if user_input in ['QUIT', 'EXIT', 'Q']:
            break

        if user_input == '':
            continue

        result = calculate_angles_cli(user_input)
        print(f"\n{result}")

if __name__ == "__main__":
    main()

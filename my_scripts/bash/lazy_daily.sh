#!/bin/bash

# Папка загрузок
DOWNLOADS="$HOME/Загрузки"

# Папка, где будут создаваться задачи
TARGET_BASE="$HOME/Work/daily"

LAST=""
LAST_SIZE=0

while true; do

    # Поиск самого нового zip-архива
    ARCHIVE=$(find "$DOWNLOADS" -maxdepth 1 -name "*.zip" -printf "%T@ %p\n" \
        | sort -nr | head -n 1 | cut -d' ' -f2-)

    # Проверяем: архив найден и это новый архив
    if [ -n "$ARCHIVE" ] && [ "$ARCHIVE" != "$LAST" ]; then

        SIZE=$(stat -c%s "$ARCHIVE")

        # Проверяем что файл перестал расти (скачивание завершено)
        if [ "$SIZE" = "$LAST_SIZE" ]; then

            # Определяем номер папки ЗадачаN
            i=0
            while [ -d "$TARGET_BASE/Задача$i" ]; do
                i=$((i+1))
            done

            TASK_DIR="$TARGET_BASE/Задача$i"
            mkdir -p "$TASK_DIR"
            
            echo "$(basename "$TASK_DIR") создана"

            # Распаковка архива
            unzip -q "$ARCHIVE" -d "$TASK_DIR"

            # Удаляем архив после успешной распаковки
            rm "$ARCHIVE"
            
            echo "$(basename "$ARCHIVE") удалён"

            # Ищем geojson файлы
            mapfile -t GEOJSON_FILES < <(find "$TASK_DIR" -type f -name "*.geojson")

            COUNT=${#GEOJSON_FILES[@]}

            echo "Найдено файлов формата geojson : $COUNT"

            # Просто открываем папку
            dolphin "$TASK_DIR" &

            # Ищем docx файл
            DOCX=$(find "$TASK_DIR" -name "*.docx" | head -n 1)

            if [ -n "$DOCX" ]; then
                libreoffice --writer "$DOCX" &
            fi

            # Запоминаем обработанный архив
            LAST="$ARCHIVE"
            LAST_SIZE=0

        else
            LAST_SIZE="$SIZE"
        fi
    fi

    sleep 3
done

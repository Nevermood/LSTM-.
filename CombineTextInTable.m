% Предполагаем, что таблица newsTable уже создана и содержит столбцы 'headline' и 'short_description'
clc;
% Объединение заголовка и краткого описания с явным указанием пробела между ними,
% приведение к нижнему регистру. Используем cellfun с оператором [] для конкатенации.
combinedText = lower(cellfun(@(x,y) [x, ' ', y], newsTable.headline, newsTable.short_description, 'UniformOutput', false));

% Удаление знаков пунктуации: заменяем все символы, не являющиеся буквенно-цифровыми или пробелами, на пустую строку
combinedText = regexprep(combinedText, '[^\w\s]', '');

% Добавляем новый столбец в таблицу
newsTable.CombinedText = combinedText;

% Сохраняем обновленную таблицу в MAT-файл
save('newsTableCombined.mat', 'newsTable');

% Выводим первые несколько строк таблицы для проверки
disp(head(newsTable));

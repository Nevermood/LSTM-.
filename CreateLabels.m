clc;
% Определяем список категорий в нужном порядке
categoriesList = {'POLITICS', 'WELLNESS', 'ENTERTAINMENT', 'TRAVEL', 'STYLE & BEAUTY', 'PARENTING'};

% Преобразуем текстовый столбец category в числовой формат с учетом заданного порядка
% Функция categorical создаст категориальную переменную, а double преобразует её в числа от 1 до 6.
newsTable.CategoryNum = double(categorical(newsTable.category, categoriesList));

% Выводим примеры нескольких записей:
% Для примера выводим первые 5 записей, показывая выровненную последовательность и числовой класс
fprintf('Примеры записей с выровненными последовательностями и числовой категорией:\n');
numExamples = min(5, height(newsTable));
for i = 1:numExamples
    fprintf('Запись %d:\n', i);
    fprintf('Выровненная последовательность: ');
    disp(newsTable.PaddedSequence{i});
    fprintf('Числовая категория: %d\n\n', newsTable.CategoryNum(i));
end

% Сохраняем обновленную таблицу в MAT-файл
save('newsTable_final.mat', 'newsTable');
fprintf('Обновленная таблица сохранена в файле newsTable_final.mat\n');

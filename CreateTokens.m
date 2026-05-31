% Предполагаем, что таблица newsTable уже существует и содержит столбец CombinedText
clc;
% Выполняем токенизацию: разбиваем каждую строку на токены (слова) по пробелам
tokens = cellfun(@(txt) strsplit(txt), newsTable.CombinedText, 'UniformOutput', false);

% Добавляем новый столбец в таблицу
newsTable.Tokens = tokens;

% Выводим примеры токенов для первых 5 записей (или меньше, если записей меньше)
numExamples = min(5, height(newsTable));
for i = 1:numExamples
    fprintf('Запись %d токены:\n', i);
    disp(newsTable.Tokens{i});
end

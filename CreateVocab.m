% Предполагаем, что таблица newsTable уже существует и содержит столбец 'Tokens'
% Каждая ячейка в newsTable.Tokens содержит массив токенов (слов) для соответствующей записи
clc;
% 1. Объединяем все токены из всех записей в один ячейковый массив
allTokens = [newsTable.Tokens{:}];

% 2. Выделяем уникальные токены
uniqueTokens = unique(allTokens);

% 3. Создаем словарь с использованием containers.Map
%    Зарезервируем специальный токен PAD с индексом 1
vocab = containers.Map;
vocab('<PAD>') = 1;
currentIndex = 2;

% Назначаем индексы для остальных уникальных токенов
for i = 1:length(uniqueTokens)
    token = uniqueTokens{i};
    vocab(token) = currentIndex;
    currentIndex = currentIndex + 1;
end

% 4. Получаем ключи и соответствующие им значения (индексы)
vocabKeys = vocab.keys;
vocabValues = cell2mat(vocab.values);

% Сортируем пары по индексам (значениям)
[sortedValues, sortIdx] = sort(vocabValues);
sortedKeys = vocabKeys(sortIdx);

% 5. Выводим в консоль первые 50 слов с их индексами
numToPrint = min(50, length(sortedKeys));
fprintf('Первые %d слов в словаре:\n', numToPrint);
for i = 1:numToPrint
    fprintf('Индекс %d: %s\n', sortedValues(i), sortedKeys{i});
end

% 6. Сохраняем словарь в MAT-файл
save('vocab.mat', 'vocab');
fprintf('Словарь сохранен в файл vocab.mat\n');

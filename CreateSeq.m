% Предполагаем, что таблица newsTable уже содержит столбец 'Tokens'
% и что словарь 'vocab' уже создан (специальный токен PAD имеет индекс 1).
clc;
numEntries = height(newsTable);       % число записей в таблице
numericSequences = cell(numEntries, 1); % инициализируем ячейковый массив для числовых последовательностей

for i = 1:numEntries
    tokenList = newsTable.Tokens{i};  % извлекаем токены для i-й записи
    seqLength = numel(tokenList);     % длина последовательности токенов
    seqIndices = zeros(1, seqLength); % инициализируем вектор индексов
    
    for j = 1:seqLength
        token = tokenList{j};
        % Если токен есть в словаре, получаем его индекс,
        % иначе (теоретически не должно быть, т.к. словарь построен на основе токенов) используем индекс PAD
        if isKey(vocab, token)
            seqIndices(j) = vocab(token);
        else
            seqIndices(j) = vocab('<PAD>');
        end
    end
    
    numericSequences{i} = seqIndices; % сохраняем числовую последовательность для записи i
end

% Добавляем новый столбец в таблицу
newsTable.NumericSequence = numericSequences;

% Выводим примеры первых 5 преобразованных последовательностей
numPrint = min(5, numEntries);
fprintf('Примеры преобразованных последовательностей:\n');
for i = 1:numPrint
    fprintf('Запись %d: ', i);
    disp(newsTable.NumericSequence{i});
end

% Сохраняем обновленную таблицу в MAT-файл
save('newsTable_numeric.mat', 'newsTable');
fprintf('Обновленная таблица сохранена в файле newsTable_numeric.mat\n');

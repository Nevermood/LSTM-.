clc;
% Задаем требуемую длину последовательности
targetLength = 100;

% Получаем число записей в таблице
numEntries = height(newsTable);

% Инициализируем ячейковый массив для выровненных последовательностей
paddedSequences = cell(numEntries, 1);

for i = 1:numEntries
    % Извлекаем числовую последовательность для текущей записи
    seq = newsTable.NumericSequence{i};
    lenSeq = length(seq);
    
    if lenSeq < targetLength
        % Если последовательность короче, добавляем PAD (индекс 1) в конец
        paddedSeq = [seq, repmat(1, 1, targetLength - lenSeq)];
    else
        % Если последовательность длиннее, обрезаем до первых 100 элементов
        paddedSeq = seq(1:targetLength);
    end
    
    % Сохраняем выровненную последовательность
    paddedSequences{i} = paddedSeq;
end

% Добавляем новый столбец в таблицу
newsTable.PaddedSequence = paddedSequences;

% Выводим примеры первых 5 выровненных последовательностей
fprintf('Примеры выровненных последовательностей:\n');
for i = 1:min(5, numEntries)
    fprintf('Запись %d: ', i);
    disp(newsTable.PaddedSequence{i});
end

% Сохраняем обновленную таблицу в MAT-файл
save('newsTable_padded.mat', 'newsTable');
fprintf('Обновленная таблица с выровненными последовательностями сохранена в файле newsTable_padded.mat\n');

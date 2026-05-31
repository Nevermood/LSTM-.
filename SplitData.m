clc;
% 1. Извлекаем необходимые столбцы
dataForClassification = newsTable(:, {'PaddedSequence', 'CategoryNum'});

% 2. Определяем пропорцию для обучающей выборки (80%)
trainRatio = 0.8;
numEntries = height(dataForClassification);

% Перемешиваем индексы для случайного разбиения
indices = randperm(numEntries);
trainCount = floor(trainRatio * numEntries);

% Разбиваем индексы на обучающие и валидационные
trainIndices = indices(1:trainCount);
valIndices = indices(trainCount+1:end);

% Формируем обучающие и валидационные таблицы
trainingData = dataForClassification(trainIndices, :);
validationData = dataForClassification(valIndices, :);

% 3. Сохраняем полученные данные в MAT-файлы
save('trainingData.mat', 'trainingData');
save('validationData.mat', 'validationData');

% 4. Выводим примеры из обучающей выборки (например, первые 5 записей)
fprintf('Примеры обучающих данных:\n');
numExamples = min(5, height(trainingData));
for i = 1:numExamples
    fprintf('Запись %d:\n', i);
    disp(trainingData(i, :));
end

fprintf('Обучающие и валидационные данные сохранены в файлы trainingData.mat и validationData.mat\n');

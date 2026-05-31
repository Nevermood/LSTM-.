clc;
%% Шаг 1. Загрузка обученной модели
modelFile = 'newsLSTMModel91per.mat';
load(modelFile, 'net');  % Предполагаем, что в файле сохранена переменная net
fprintf('Модель загружена из %s\n', modelFile);

%% Шаг 2. Загрузка валидационных данных
dataFile = 'validationData.mat';
load(dataFile, 'validationData');
fprintf('Валидационные данные загружены из %s\n', dataFile);

% Предполагаем, что validationData содержит столбцы:
%   - PaddedSequence (ячейковый массив с выровненными последовательностями)
%   - CategoryNum (числовой столбец с метками классов от 1 до 6)

XVal = validationData.PaddedSequence;   % Входные данные (выровненные последовательности)
YValNum = validationData.CategoryNum;   % Числовые метки

%% Шаг 3. Определяем список категорий (в том же порядке, что использовался при обучении)
categoriesList = {'POLITICS', 'WELLNESS', 'ENTERTAINMENT', 'TRAVEL', 'STYLE & BEAUTY', 'PARENTING'};

% Преобразуем числа в категориальные метки (для удобства проверки, не обязательно)
YValCat = categorical(YValNum, 1:6, categoriesList);

%% Шаг 4. Выполняем предсказание модели
% Функция classify вернёт категориальный вектор, соответствующий выходу сети
predictedCat = classify(net, XVal);

% Если нужно получить числовые индексы предсказаний:
predictedNum = double(predictedCat);

%% Шаг 5. Выводим несколько примеров предсказаний
numToShow = 5;  % число примеров для вывода
numToShow = min(numToShow, height(validationData));

fprintf('\nПримеры предсказаний на валидационном наборе:\n\n');
for i = 1:numToShow
    % Фактическое значение
    actualNum = YValNum(i);
    actualText = categoriesList{actualNum};

    % Предсказание
    predNum = predictedNum(i);
    predText = categoriesList{predNum};

    fprintf('Запись %d:\n', i);
    fprintf('  Предсказанный класс (число): %d\n', predNum);
    fprintf('  Предсказанный класс (текст): %s\n', predText);
    fprintf('  Фактический класс   (число): %d\n', actualNum);
    fprintf('  Фактический класс   (текст): %s\n', actualText);
    fprintf('\n');
end

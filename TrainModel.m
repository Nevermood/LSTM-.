clc;
%% Загрузка данных и определение параметров
% Загружаем обучающие и валидационные данные
load('trainingData.mat', 'trainingData');      % содержит столбцы: PaddedSequence, CategoryNum
load('validationData.mat', 'validationData');

% Загружаем словарь для определения размера эмбеддинга
load('vocab.mat', 'vocab');
vocabKeys = vocab.keys;
vocabSize = length(vocabKeys);  % размер словаря (количество уникальных токенов + специальный <PAD>)

% Преобразуем метки в категориальный тип
XTrain = trainingData.PaddedSequence;  % ячейковый массив числовых последовательностей
YTrain = categorical(trainingData.CategoryNum);  % метки классов от 1 до 6

XValidation = validationData.PaddedSequence;
YValidation = categorical(validationData.CategoryNum);

%% Определение архитектуры сети
% Параметры модели
embeddingDimension = 300;   % размер эмбеддинга (можно экспериментировать: 50, 100, 200 и т.д.)
numHiddenUnits = 128;       % число нейронов в LSTM слое
numClasses = 6;             % число классов

layers = [ ...
    sequenceInputLayer(1, 'Name', 'input')                    % вход: последовательность скалярных значений (индексы слов)
    wordEmbeddingLayer(embeddingDimension, vocabSize, 'Name', 'embedding') % преобразование индексов в плотные векторы
    bilstmLayer(128, 'OutputMode', 'sequence', 'Name', 'bilstm1') % Первый BiLSTM, возвращает полную последовательность
    dropoutLayer(0.3, 'Name', 'dropout1')                     % Dropout после первого BiLSTM
    bilstmLayer(64, 'OutputMode', 'last', 'Name', 'bilstm2')  % Второй BiLSTM, возвращает последнее состояние
    dropoutLayer(0.3, 'Name', 'dropout2')                     % Dropout после второго BiLSTM
    fullyConnectedLayer(numClasses, 'Name', 'fc')             % Полносвязный слой для классификации
    softmaxLayer('Name', 'softmax')                           % Softmax для вероятностей классов
    classificationLayer('Name', 'classoutput')];              % Классификационный слой

%% Настройка параметров обучения
options = trainingOptions('adam', ...
    'ExecutionEnvironment', 'gpu', ...
    'InitialLearnRate', 5e-4, ...
    'LearnRateSchedule', 'piecewise', ... % Затухание скорости
    'LearnRateDropFactor', 0.1, ...       % Уменьшение в 10 раз
    'LearnRateDropPeriod', 10, ...        % Каждые 10 эпох
    'MaxEpochs', 4, ...
    'MiniBatchSize', 32, ...
    'Shuffle', 'every-epoch', ...
    'ValidationData', {XValidation, YValidation}, ...
    'ValidationFrequency', 30, ...
    'Verbose', true, ...
    'Plots', 'training-progress');

%% Обучение модели
net = trainNetwork(XTrain, YTrain, layers, options);

%% Сохранение обученной модели
save('newsLSTMModel.mat', 'net');
fprintf('Модель обучена и сохранена в файле newsLSTMModel.mat\n');

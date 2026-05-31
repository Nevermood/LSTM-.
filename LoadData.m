% Путь к файлу JSON
filePath = 'DataSet\News_Category_Dataset_v3.json';

% Открываем файл для чтения
fid = fopen(filePath, 'r');
if fid == -1
    error('Не удалось открыть файл: %s', filePath);
end

% Инициализация ячейкового массива для хранения записей
data = {};

% Читаем файл построчно
while ~feof(fid)
    line = fgetl(fid);
    if ischar(line)
        try
            % Декодируем строку из формата JSON в структуру
            record = jsondecode(line);
            data{end+1, 1} = record;
        catch ME
            fprintf('Ошибка декодирования строки: %s\n', ME.message);
        end
    end
end

% Закрываем файл
fclose(fid);

% Преобразуем ячейку со структурами в массив структур
dataStruct = [data{:}];

% Задаём необходимые категории для отбора
desiredCategories = {'POLITICS', 'WELLNESS', 'ENTERTAINMENT', 'TRAVEL', 'STYLE & BEAUTY', 'PARENTING'};

% Извлекаем категории из каждой записи
allCategories = {dataStruct.category};

% Логический индекс для выбранных категорий
filterIdx = ismember(allCategories, desiredCategories);

% Фильтруем записи по категориям
filteredData = dataStruct(filterIdx);

% Ограничиваем количество записей до 10,000 (если их больше)
if numel(filteredData) > 10000
    filteredData = filteredData(1:10000);
end

% Преобразуем отфильтрованные данные в таблицу
newsTable = struct2table(filteredData);

% Выводим первые несколько строк таблицы для проверки
disp(head(newsTable));

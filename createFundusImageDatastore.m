function [data,encodedLabels] = createFundusImageDatastore(images,labels,numClasses,inputSize,doAugmentation,miniBatchSize)

imageList = string(images);
numImages = numel(imageList);

% Encode the labels.
encodedLabels = zeros(numImages,numClasses);
for i = 1:numImages
    for j = 1:numClasses
        if j-1 == labels(i)
            encodedLabels(i,j) = 1;
        end
    end
end

% Define the image augmentation scheme.
imageAugmenter = imageDataAugmenter( ...
    RandXReflection=true, ...
    RandXTranslation=[-5 5], ...
    RandYTranslation=[-5 5], ...
    RandXShear=[-3 3], ...
    RandRotation=[-10 10]);

% Store the data in a table.
dataTable = table(Size=[numImages 2], ...
    VariableTypes=["string" "double"], ...
    VariableNames=["File_Location" "Labels"]);

dataTable.File_Location = imageList;
dataTable.Labels = encodedLabels;

if doAugmentation
    data = augmentedImageDatastore(inputSize(1:2),dataTable, ...
        DataAugmentation=imageAugmenter);
else
    data = augmentedImageDatastore(inputSize(1:2),dataTable);
end

data.MiniBatchSize = miniBatchSize;
end
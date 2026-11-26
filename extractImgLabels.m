function [images,labels] = extractImgLabels(inputTbl, imageDir)

% Get all the image files from the image folder
fileList = dir(fullfile(imageDir,"*.jpg")); 

% List of images
desiredOrder = {fileList.name}';
% Filter the images (discard images of class label 5)
filteredOrder = desiredOrder(ismember(desiredOrder,inputTbl.Images));
matchingRowsTbl = inputTbl(ismember(inputTbl.Images,filteredOrder), :);

% Find the order of images in the table
[~,orderIdx] = ismember(matchingRowsTbl.Images,filteredOrder);

% Sort the table based on the order indices
[~,sortIdx] = sort(orderIdx);

% Reorder the table
inputTblSorted = matchingRowsTbl(sortIdx,:);

images = string(fullfile(imageDir,inputTblSorted.Images));
labels = inputTblSorted.Labels;

end
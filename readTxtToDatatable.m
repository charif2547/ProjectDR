function tbl = readTxtToDatatable(file)

% Open the text file
fileID = fopen(file,"r");

% Read the data from the file
data = textscan(fileID,"%s %f");

% Close the file
fclose(fileID);

% Extract labels and values
labels = data{1};
values = data{2};

% Create a table
tbl = table(labels,values,VariableNames=["Images","Labels"]);

% There is a sixth category (label 5) which indicates the images with poor quality.
% Remove the class label 5 from the table
tbl(tbl.Labels==5,:) = [];

end
function img = preprocessFundusImage(img,inputSize)

% 1. Apply CLAHE to enhance the image
RGB = img;
LAB = rgb2lab(RGB);
L = LAB(:,:,1)/100;
L = adapthisteq(L,NumTiles=[8 8],ClipLimit=0.05);
LAB(:,:,1) = L*100;
imgEnh = lab2rgb(LAB);


% 2. Apply gaussian filter
imgBlur = imgaussfilt(imgEnh,2);

% 3. Apply cropping to remove the dark pixel (black padding)

% Convert the image to grayscale
grayImg = rgb2gray(img);
% Ensure the image is binary
binaryImg = imbinarize(grayImg);
% Find the properties of the connected components
props = regionprops(binaryImg,"BoundingBox");
% Find the bounding box of the largest object
maxArea = 0;
maxBoundingBox = [];

for i = 1:length(props)
    % Calculate area of the bounding box
    boundingBox = props(i).BoundingBox;
    area = boundingBox(3) * boundingBox(4);   
    % Update the largest area and corresponding bounding box
    if area > maxArea
        maxArea = area;
        maxBoundingBox = boundingBox;
    end
end

% Crop the image using the largest bounding box
imgCropped = imcrop(imgBlur, maxBoundingBox);

% 4.Apply normalization

% Separate the RGB channels
R = double(imgCropped(:, :, 1));
G = double(imgCropped(:, :, 2));
B = double(imgCropped(:, :, 3));

% Normalize each channel
R_norm = (R - mean(R(:))) / std(R(:));
G_norm = (G - mean(G(:))) / std(G(:));
B_norm = (B - mean(B(:))) / std(B(:));

% Combine the normalized channels
imgNorm = cat(3, R_norm, G_norm, B_norm);
% Scale the normalized image to [0, 1] 
imgNorm = (imgNorm - min(imgNorm(:))) / (max(imgNorm(:)) - min(imgNorm(:)));

% 5. Apply resizing to network input size
imgProc = imresize(imgNorm,inputSize(1:2));

% Preprocessed image output
img = imgProc;

end
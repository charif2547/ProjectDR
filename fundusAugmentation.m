function imgOut = fundusAugmentation(imgIn, doAugmentation, inputSize)
    imgOut = im2double(imgIn);

    if doAugmentation
        % CLAHE เฉพาะ channel เขียว
        imgOut(:,:,2) = adapthisteq(imgOut(:,:,2));

        % Optional: random flip/rotate
        if rand>0.5, imgOut = fliplr(imgOut); end
        if rand>0.5, imgOut = imrotate(imgOut, randi([-15 15]), 'bilinear', 'crop'); end
    end

    % Resize ให้ตรง network input
    imgOut = imresize(imgOut, inputSize(1:2));

    % Color normalization per channel
    for c = 1:3
        imgOut(:,:,c) = (imgOut(:,:,c)-mean2(imgOut(:,:,c))) / std2(imgOut(:,:,c));
    end
end

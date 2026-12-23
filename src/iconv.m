function opt = iconv(image,red,green,blue)
if ismatrix(image)
    opt = image;
    return
end
opt = uint8(red*double(image(:,:,1)) + green*double(image(:,:,2)) + blue*double(image(:,:,3)));
end

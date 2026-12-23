function mask = itresh(image,threshold)
mask = double(double(image) <= threshold);
end

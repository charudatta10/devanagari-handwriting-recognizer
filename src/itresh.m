function mask = itresh(image,threshold)
gray = double(image);
% Some PNG readers return logical or normalized pixels for bilevel scans.
if islogical(image) || (~isempty(gray) && max(gray(:)) <= 1 && threshold > 1)
    gray = 255 * gray;
elseif isa(image,'uint16')
    gray = gray / 257;
end
mask = double(gray <= threshold);
end

function text = read_page(filename, output, threshold)
% Input is a dark-on-light page with whitespace between glyphs.
if nargin < 2, output = 'new_file.txt'; end
if nargin < 3, threshold = 127; end
gray = iconv(imread(filename),0.299,0.587,0.114);
samples = segment_glyphs(itresh(gray,threshold));
text = classify_page(samples,output);
end

function test_pipeline
rng(42);
scan = imread('original_hand_written_text.tif');
gray = iconv(scan,0.3,0.2,0.1);
assert(isequal(gray,iconv(gray,1,0,0)));
assert(isequal(gray,imask(gray,[0 0 0; 0 1 0; 0 0 0])));
page = segment_glyphs(itresh(gray,100));
assert(size(page,1)>0 && size(page,2)==400);
fprintf('Sample page produced %d glyph candidates\n',size(page,1));
img = 255*ones(15,14);
img(1:5,1:4) = 0;
img(1:5,8:12) = 0;
img(10:15,10:14) = 0;
samples = segment_glyphs(itresh(img,100));
assert(isequal(size(samples),[3 400]));
assert(isempty(segment_glyphs(zeros(8))));
training = eye(2,400);
bits = dec2bin([65;66],8)-'0';
assert(strcmp(recognize_glyphs(training,training,bits),'AB'));
disp('Segmentation and classifier fixtures passed');
end

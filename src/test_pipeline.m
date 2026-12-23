function test_pipeline
rng(42);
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

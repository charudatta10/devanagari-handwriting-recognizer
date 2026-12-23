function result = recognize_glyphs(samples, training, bits)
% Each training row has one corresponding MSB-first Unicode label.
assert(~isempty(samples) && size(samples,2)==size(training,2), 'Check feature dimensions');
assert(size(training,1)==size(bits,1) && ~isempty(bits) && size(bits,2)<=16, 'Check label dimensions');
assert(all(bits(:)==0 | bits(:)==1), 'Expected binary labels');
result = it_perceptron(double(training),double(bits),double(samples));
end

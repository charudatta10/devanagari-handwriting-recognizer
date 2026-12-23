function [text, ids] = classify_page(samples, output)
% Use saved parameters without retraining each time the GUI runs.
root = fileparts(mfilename('fullpath'));
model = load(fullfile(root,'final_wght.mat'),'W1','W2','W3','b1','b2','b3');
labels = strsplit(strtrim(fileread(fullfile(root,'labels.txt'))));
assert(~isempty(samples) && size(samples,2)==400, 'Expected nonempty 20 by 20 glyphs');
hidden = max(0,single(samples)*model.W1 + model.b1);
hidden = max(0,hidden*model.W2 + model.b2);
scores = hidden*model.W3 + model.b3;
[~,ids] = max(scores,[],2);
assert(numel(labels)==size(scores,2), 'Class order does not match model');
text = [labels{ids}];
if nargin > 1
    file = fopen(output,'wb');
    assert(file >= 0, 'Cannot open output file');
    cleanup = onCleanup(@() fclose(file));
    bytes = unicode2native(text,'UTF-8');
    assert(fwrite(file,bytes,'uint8') == numel(bytes), 'Incomplete text output');
end
end

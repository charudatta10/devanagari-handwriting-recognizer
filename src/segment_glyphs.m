function samples = segment_glyphs(mask)
% Foreground is one. Split on blank rows, then blank columns.
% Keep the original 20 x 20 column-major feature convention.
samples = zeros(0,400);
rows = runs(any(mask,2));
for r = 1:size(rows,1)
    line = mask(rows(r,1):rows(r,2),:);
    cols = runs(any(line,1));
    for c = 1:size(cols,1)
        glyph = line(:,cols(c,1):cols(c,2));
        glyph = glyph(any(glyph,2),:);
        if min(size(glyph)) < 3, continue; end
        ri = round(linspace(1,size(glyph,1),20));
        ci = round(linspace(1,size(glyph,2),20));
        samples(end+1,:) = reshape(glyph(ri,ci),1,400);
    end
end
end

function indices = runs(active)
edges = diff([false; active(:); false]);
indices = [find(edges == 1), find(edges == -1)-1];
end

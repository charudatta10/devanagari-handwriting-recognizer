function simplegui_neww
f=figure('visible','off','color','white','position',[0,0,600,400]);
set(f,'name','simplegui')
b=0;
hsttext=uicontrol('style','text','position',[100,300,400,50],'string',...
    'Devanagari Script Recognition','FontSize',24,'backgroundcolor','white');
hsttext1=uicontrol('style','text','position',[100,250,200,50],...
         'FontSize',20,'visible','off','backgroundcolor','white');
huitext=uicontrol('style','edit','position',[300,250,200,50],'visible','off');
uicontrol('style','pushbutton','string','rgb2gray',...
        'position',[100,200,200,50],'callback',@callbackfn1);
uicontrol('style','pushbutton','string','mask',...
        'position',[300,200,200,50],'callback',@callbackfn2); 
uicontrol('style','pushbutton','string','threshold',...
        'position',[100,150,200,50],'callback',@callbackfn3);
uicontrol('style','pushbutton','string','segment',...
        'position',[300,150,200,50],'callback',@callbackfn4);   
uicontrol('style','pushbutton','string','recognition',...
        'position',[100,100,200,50],'callback',@callbackfn5); 
uicontrol('style','pushbutton','string','select',...
        'position',[300,100,200,50],'callback',@callbackfn6); 
movegui(f,'center')
set(f,'visible','on');
set([hsttext,hsttext1,huitext],'visible','on'); 
function callbackfn1(~,~)
 set(hsttext1,'string','rgb2gray');
  printstr=get(huitext,'string');
  factnum=sscanf(printstr,'%f');
  if numel(factnum)~=3 || any(~isfinite(factnum))
      errordlg('Enter three weights separated by spaces.'); return;
  end
  b=iconv(b,factnum(1),factnum(2),factnum(3));
  figure;
  imshow(b)
  title('grayscale image')
  
end
function callbackfn2(~,~)
    set(hsttext1,'string','filter coef.');
 printstr=get(huitext,'string');
 factnum=sscanf(printstr,'%f');
  width=sqrt(numel(factnum));
  if ndims(b)~=2 || mod(width,2)~=1 || any(~isfinite(factnum))
      errordlg('Use a grayscale image and an odd square of coefficients.'); return;
  end
  b=imask(b,reshape(factnum,width,width)');
  figure;
  imshow(b)
  title('filterd image')
end
function callbackfn3(~,~)
    set(hsttext1,'string','threshold level');
 printstr=get(huitext,'string');
 factnum=sscanf(printstr,'%f');
  if ndims(b)~=2 || numel(factnum)~=1 || ~isfinite(factnum)
      errordlg('Use a grayscale image and one numeric threshold.'); return;
  end
  b=itresh(b,factnum);
  figure;
  imshow(b)
  title('binary image')
end
function callbackfn4(~,~)
    set(hsttext1,'string','segment');
    set(huitext,'visible','off');
    if ndims(b)~=2 || ~all(b(:)==0 | b(:)==1)
        set(huitext,'visible','on');
        errordlg('Apply thresholding first.'); return;
    end
    b=segment_glyphs(b);
   disp('Segmentation complete');
end
function callbackfn5(~,~)
   set(hsttext1,'string','recognise');
   set(huitext,'visible','off'); 
   if isempty(b) || size(b,2) ~= 400
       errordlg('Segment a binary page first.'); return;
   end
   if ~isfile('final_wght.mat') || ~isfile('final_desire.mat')
       errordlg('Provide final_wght.mat and final_desire.mat in src. See README.'); return;
   end
   x=load('final_wght.mat');
   w=load('final_desire.mat');

   result=recognize_glyphs(b,x.input,w.desired_out);
   disp(result);
   c=fopen('new_file.txt','w');
   bytes = unicode2native(result, 'UTF-8');
   fwrite(c, bytes, 'uint8');
   fclose(c);
end
function callbackfn6(~,~)
[a, folder] = uigetfile({'*.jpg;*.tif;*.png;*.gif','All Image Files';...
          '*.*','All Files' });
if isequal(a,0), return; end
set(huitext,'visible','on');
b=imread(fullfile(folder,a));
figure;
imshow(b)
title('original image')
end
end
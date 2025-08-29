clc;

load Norm;
load Tumor;


[FileName,PathName] = uigetfile('*.jpg;*.png;*.bmp','Pick an MRI Image');
if isequal(FileName,0)||isequal(PathName,0)
    warndlg('User Press Cancel');
else
    P = imread([PathName,FileName]);
    P = imresize(P,[200,200]);
    
    
    figure(1)
    imshow(P);
    title('Input Image');
    
    gr=rgb2gray(P);
    
    figure(2)
    imshow(gr);
    title('GrayScale Image');
    
    F1 = medfilt2(gr);
    F2 = stdfilt(gr);           
    F3 = wiener2(gr,[5 5]);
    
    se = strel('disk',5);
    F4 = imopen(gr,se);
    
    F5=imclose(gr,se);
    
    se1 = strel('disk',15);
    back = imopen(gr,se1);
    en1= gr - back;
    %en2 = imadjust(en1);
    en2 = imadjust(gr);
    
    figure
    subplot(2,3,1)
    imshow(F1)
    title('Median Filter')

    subplot(2,3,2)
    imshow(F2,[])
    title('Std Filter')
    
    subplot(2,3,3)
    imshow(F3)
    title('Wiener Filter')
    
    subplot(2,3,4)
    imshow(F4,[])
    title('Morphology Open')
    
    subplot(2,3,5)
    imshow(F5,[])
    title('Morphology Close')

    subplot(2,3,6)
    imshow(en2)
    title('Enhanced Image')
    
       
    T = graythresh(en2);        
    %S = im2bw(en2,T);     
    S = im2bw(P,.6);
    S = bwareaopen(S,80); 
    
    figure,
    imshow(S);
    title('Segmented Image');
    
    e1=edge(gr,'Prewitt');
    e2=edge(gr,'Roberts');
    e3=edge(gr,'Sobel');
    
    figure
    subplot(1,3,1)
    imshow(e1)
    title('Prewitt Edge')

    subplot(1,3,2)
    imshow(e2)
    title('Roberts')
    
    subplot(1,3,3)
    imshow(e3)
    title('Sobel')
    
    corners   = detectFASTFeatures(gr);
    strongest = selectStrongest(corners,1);
    [hog1,validPoints,ptVis] = extractHOGFeatures(P,strongest);
    
    if(length(hog1)==0)
        fhog = extractHOGFeatures(P);
        hog1=fhog(1:36);
    end
    hog1
    
    qryFt=[hog1];
    
    k1=1;
    for i=1:length(Norm)
        in1(k1,:)=Norm{i,1};
        k1=k1+1;
    end

    for i=1:length(Tumor)
        in1(k1,:)=Tumor{i,1};
        k1=k1+1;
    end
    
    [pre, misclass1, acc1]=SVM1(in1,qryFt);
    pre

    if(pre==0)
        msgbox('Normal Image');
    else
        msgbox('Tumor Image');
    end

    
    [misclass2, acc2]=DS_1(in1);
    
    figure
    y1=[acc1 acc2];
    gr1=bar(y1);
    title('Performance - Accuracy');
    Labels={'SVM','DS'};
    set(gca, 'XTick', 1:2, 'XTickLabel', Labels);
    set(gr1, 'FaceColor','b');
    ylabel('Value');

    
    figure
    y1=[misclass1 misclass2];
    gr1=bar(y1);
    title('Performance - Error');
    Labels={'SVM','DS'};
    set(gca, 'XTick', 1:2, 'XTickLabel', Labels);
    set(gr1, 'FaceColor','g');
    ylabel('Value');
    
end
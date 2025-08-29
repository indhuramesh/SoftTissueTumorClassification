clc;
warning off
dbstop if error


%% Feature extraction - 
% Normal - 0
file1 = dir('.\Normal\*.jpg');

for In = 1 : length(file1)
 
          fprintf('%s\n',file1(In).name);
          PreImage = (imread(['.\Normal\' file1(In).name ]));
          PreImage = imresize(PreImage,[200,200]);
          %Feature = ExtractFeatures(PreImage,0) ; 
          I=rgb2gray(PreImage);
          corners   = detectFASTFeatures(I);
          strongest = selectStrongest(corners,1);
          [hog1,validPoints,ptVis] = extractHOGFeatures(PreImage,strongest);
    
          if(length(hog1)==0)
            fhog = extractHOGFeatures(PreImage);
            hog1=fhog(1:36);
          end
          Feature=[hog1 0];
                
       
          Norm{In,1} = real(Feature);
          Norm{In,2} = [file1(In).name ];
         
          Len1(In) = length(Norm{In,1});
          %In
          
          
end

%% Feature extraction 
% Tumor - 1
file2 = dir('.\Tumor\*.jpg');

for In = 1 : length(file2)
 
          fprintf('%s\n',file2(In).name);
          PreImage = (imread(['.\Tumor\' file2(In).name ]));                    
          PreImage = imresize(PreImage,[200,200]);          
          %Feature = ExtractFeatures(PreImage,1) ; 
          I=rgb2gray(PreImage);
          corners   = detectFASTFeatures(I);
          strongest = selectStrongest(corners,1);
          [hog1,validPoints,ptVis] = extractHOGFeatures(PreImage,strongest);
    
          if(length(hog1)==0)
            fhog = extractHOGFeatures(PreImage);
            hog1=fhog(1:36);
          end
          Feature=[hog1 1];
          
       
         %% Combain all feature
       
          Tumor{In,1} = real(Feature);
          Tumor{In,2} = [file2(In).name ];
         
          Len2(In) = length(Tumor{In,1});
          %In          
          
          
end

max_v1 = max(Len1);

for i = 1 : size(Norm,1)
    
    if ~isequal(length(Norm{i,1}),max_v1)
        S = Norm{i,1} ;
        S(end+1:max_v1) = 0;
        Norm{i,1} = S ;
        clear S
    end 
end


max_v2 = max(Len2);

for i = 1 : size(Tumor,1)
    
    if ~isequal(length(Tumor{i,1}),max_v2)
        S = Tumor{i,1} ;
        S(end+1:max_v2) = 0;
        Tumor{i,1} = S ;
        clear S
    end 
end

save Norm Norm
save Tumor Tumor

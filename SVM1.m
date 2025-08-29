function [pre, misclass1, acc1]=SVM1(A,Qry)

    [m, n]=size(A);
    data1=A(:,1:end-1);
    cls=A(:,end);
     
    cl = fitcsvm(data1,cls,'KernelFunction','linear',...
    'BoxConstraint',Inf,'ClassNames',[0,1]);
    
    
    CVMdl1 = crossval(cl);
    yfit = kfoldPredict(CVMdl1);
    
    misclass1 = kfoldLoss(CVMdl1)*100;
    
    [k1,k2]=size(yfit);
    cr=0;
    for i=1:k1
        %if(yfit(i,1)==cl.Y(i,1))
        if(yfit(i,1)==cls(i,1))
            cr=cr+1;   
        end
    end
    acc1=(cr/m)*100;
       
    pre=predict(cl,Qry);
    
    

end
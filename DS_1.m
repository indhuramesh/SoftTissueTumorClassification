function [misclass1, acc1]=DS_1(A)
    
    [m, n]=size(A);
    data1=A(:,1:end-1);
    cls=A(:,end);
    
    cl=fitctree(data1,cls,...
        'classNames',[0,1]);
    
    
    CVMdl1 = crossval(cl);
    yfit = kfoldPredict(CVMdl1);
    
    misclass1 = (kfoldLoss(CVMdl1))*100;
    
    [k1,k2]=size(yfit);
    cr=0;
    for i=1:k1
        if(yfit(i,1)==cls(i,1))
            cr=cr+1;   
        end
    end
    acc1=(cr/k1)*100;
end
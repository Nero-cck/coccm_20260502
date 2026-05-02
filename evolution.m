function [acc,sn,sp]=evolution(img,Ans,mask)
if nargin < 3
    tp = sum(img == 1 & Ans == 1 );
    fn = sum(img == 0 & Ans == 1 );
    tn = sum(img == 0 & Ans == 0 );
    fp = sum(img == 1 & Ans == 0 );
    acc= (tp+tn)/(tp+fn+tn+fp);
    sn = tp/(tp+fn);
    sp = tn/(tn+fp);
else
    mask(mask == 255) = 1;
    tp = sum(img == 1 & Ans == 1 & mask == 1);
    fn = sum(img == 0 & Ans == 1 & mask == 1);
    tn = sum(img == 0 & Ans == 0 & mask == 1);
    fp = sum(img == 1 & Ans == 0 & mask == 1);
    acc= (tp+tn)/(tp+fn+tn+fp);
    sn = tp/(tp+fn);
    sp = tn/(tn+fp);
end

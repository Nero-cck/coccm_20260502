function [ out_img ] = final(img, features,cluster_n )
%[ out_img ] = final( features )
%featuers是特征向量组
%%cfcm和fcm聚类
     [U] = CFCMcck(features, cluster_n, 2);
%      [~, U, ~] =fcm(features, cluster_n);
[R,C]=size(img);
count=1;
if(U(1,584)>U(2,584))
    a=0;
    b=255;
 else
     a=255;                                                                 
    b=0;
 end
for i=1:C
    for j=1:R
       
      if(U(1,count)>U(2,count))
         out_img (i,j)=a;
      else
          out_img (i,j)=b;
      end
      count=count+1;
    end
end
%% kmeans
% U = kmeans(features, cluster_n);
% [R,C]=size(img);
% count=1;
% if(U(584) == 1)
%     a=0;
%     b=255;
%  else
%      a=255;                                                                 
%     b=0;
%  end
% for i=1:C
%     for j=1:R
%       if(U(count) == 1)
%          out_img (i,j)=a;
%       else
%           out_img (i,j)=b;
%       end
%       count=count+1;
%     end
% end


out_img =out_img';
% figure,imshow(out_img );title('FCM结果图');


end
tic
%将需要调用的文件添加到路径
 addpath(genpath('co-clustering_cck_file')); 
 addpath(genpath('cosfire')); 
 addpath(genpath('phasecongruency_file')); 
 addpath(genpath('result_file')); 

for i=1:1
%% 提取图像
disp(['DRIVE test',num2str(i,'%02d')]);
img0 = imread(['DRIVE\test\images\',num2str(i,'%02d'),'_test.tif']);
mask = imread(['DRIVE\test\mask\',num2str(i,'%02d'),'_test_mask.gif']);
man = imread(['DRIVE\test\1st_manual\',num2str(i,'%02d'),'_manual1.gif']);

%% 预处理
[img_pre,mask] = preProcessing(img0,mask);
% img_pre(mask_pre == 0) =0;

%% 特征提取

%% B-cosfire
RGBimg=img0;
[output, ~] = Bcosfire(RGBimg);
output.respimage(mask==0)=0;
respimage=normalize(output.respimage,mask);
[r,c]=size(respimage);
n=r.*c;
respimage1=reshape(respimage,1,n);
% figure,
% imshow(respimage,[]);title('Bcosfier');

%% 相位一致性
% img_fake = fakepad(img_pre,mask_pre);
[M, ~ , ~ , ~ , ~, ~]=phasecong(img_pre);
M(mask==0)=0;
M=normalize(M,mask);
[r,c]=size(M); 
n=r.*c;
M1=reshape(M,1,n);
% figure,
% imshow(M);title('相位一致性');

features=[respimage1;M1]';

 %% 聚类
 %特征融合
features=double(features);
cluster_n =2;
out_img = final(img_pre,features,cluster_n );
 
%% 后处理
bw2_img = renovesmallarea(out_img,20,4);
bw2_img(mask==0)=0;
figure,
subplot(121);imshow(bw2_img);
subplot(122);imshow(man);


%% 性能测试

    man(man==255) = 1;
    mask(mask~=0) = 1;
    [acc(i),sn(i),sp(i)]=evolution(bw2_img,man,mask);
end
toc
save('result_file\Drive\Drive1\performance.mat','acc','sn','sp');
disp(['平均准确度：',num2str(acc(1))]);
disp(['平均灵敏度：',num2str(sn(1))]);
disp(['平均特异性：',num2str(sp(1))]);
disp(['平均准确度：',num2str(mean(acc))]);
disp(['平均灵敏度：',num2str(mean(sn))]);
disp(['平均特异性：',num2str(mean(sp))]);

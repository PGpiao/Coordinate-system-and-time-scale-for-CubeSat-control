clc;
clear;
format long g;

year = 2024;
month = 9;
day = 6;
hour = 7;
minute = 58;
second = 0;


% a=jd(2024,9,6,7,58,0);
a=jd(year,month,day,hour,minute,second);
% disp(a);

b=gmst(a);
% disp(b);
b1=rad2deg(b);
% disp(b1);

c = lst(b,27 + 33/60 + 52/3600);
% disp(c);
c1=rad2deg(c);
% disp(c1);


mu = 398600.4418;
r = [-2796.213, 3139.944, 5480.806];
v = [ -2.677991, 5.490606, -4.515144 ];

k=kepler1(r,v,mu);
disp(k);
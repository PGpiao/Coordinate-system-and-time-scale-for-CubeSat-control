function gmst1 = gmst(jd)
tut1 = (jd - 2451545.0)/36525.0;
disp(tut1);
theta_sec = 67310.54841 + (876600.0*3600.0 + 8640184.812866)*tut1 + 0.093104*tut1^2 - 6.2*(10^-6)*tut1^3;
gmst1 = deg2rad(mod(theta_sec/240, 360));

end
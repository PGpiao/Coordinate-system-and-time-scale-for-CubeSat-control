function jd0 = jd(year,month,day,hour,minute,second)
    jd0=367*year - floor(7*(year + floor((month + 9)/12))/4)+ floor(275*month/9) + day + 1721013.5 + ((second/60 + minute)/60 + hour)/24;367*year - floor(7*(year + floor((month + 9)/12))/4) + floor(275*month/9) + day + 1721013.5 + ((second/60 + minute)/60 + hour)/24;
end
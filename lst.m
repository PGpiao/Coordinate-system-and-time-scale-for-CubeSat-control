function lst0 = lst(gmst_rad, lon_deg)
    lst0 = mod(gmst_rad + deg2rad(lon_deg), 2*pi);
end
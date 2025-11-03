function kepler0 = kepler(r, v, mu)


r = r(:)'; v = v(:)';
rn = norm(r); vn = norm(v);

h = cross(r, v); hn = norm(h);
k = [0 0 1];
nvec = cross(k, h); nn = norm(nvec);

evec = cross(v, h)/mu - r/rn; e = norm(evec);

inc = acos(h(3)/hn);

if nn > 1e-12
    Omega = atan2(nvec(2), nvec(1));
else
    Omega = 0; 
end
if Omega < 0, Omega = Omega + 2*pi; end

if e > 1e-12 && nn > 1e-12
    omega = atan2( evec(3)/sin(inc), evec(1)*cos(Omega)+evec(2)*sin(Omega));
    if omega < 0, omega = omega + 2*pi; end
else
    omega = 0;
end

if e > 1e-12
    nu = atan2( dot(cross(evec,r), h)/ (hn*e*rn), dot(evec,r)/(e*rn));
    if nu < 0, nu = nu + 2*pi; end
else
    ux = (r * [cos(Omega) sin(Omega) 0; -sin(Omega) cos(Omega) 0; 0 0 1]')';
    nu = atan2( ux(2), ux(1) );
    if nu < 0, nu = nu + 2*pi; end
end

energy = 0.5*vn^2 - mu/rn;
a = -mu/(2*energy);
p = hn^2/mu;

n = sqrt(mu/a^3);
T = 2*pi/n;

if e < 1
    E = 2*atan(tan(nu/2)*sqrt((1-e)/(1+e)));
    if E < 0, E = E + 2*pi; end
    M = E - e*sin(E);
    if M < 0, M = M + 2*pi; end
else
    E = NaN; M = NaN;
end

kepler0 = struct('a',a,'e',e,'i',inc,'Omega',Omega,'omega',omega,'nu',nu, ...
               'M',M,'E',E,'p',p,'h',h,'nvec',nvec,'evec',evec, ...
               'energy',energy,'n',n,'T',T);
end
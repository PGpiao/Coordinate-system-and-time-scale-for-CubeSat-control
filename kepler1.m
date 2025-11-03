function elems = keple1(r, v, mu)

r = r(:); v = v(:);
R = norm(r); V = norm(v);

h = cross(r,v);
hnorm = norm(h);

evec = (1/mu)*((V^2 - mu/R)*r - dot(r,v)*v);
e = norm(evec);

energy = V^2/2 - mu/R;
a = -mu/(2*energy);

i = acos(h(3)/hnorm);

n = cross([0;0;1], h);
Omega = atan2(n(2), n(1));
if Omega<0, Omega = Omega + 2*pi; end

omega = atan2( dot(cross(n,evec),h), dot(n,evec));
if omega<0, omega = omega + 2*pi; end

nu = atan2( dot(cross(evec,r),h), dot(evec,r));
if nu<0, nu = nu + 2*pi; end

E = 2*atan( sqrt((1-e)/(1+e)) * tan(nu/2));
if E<0, E = E + 2*pi; end

M = E - e*sin(E);

elems.i = rad2deg(i);
elems.a = a;
elems.e = e;
elems.Omega = rad2deg(Omega);
elems.omega = rad2deg(omega);
elems.nu = rad2deg(nu);
elems.M = rad2deg(M);
end

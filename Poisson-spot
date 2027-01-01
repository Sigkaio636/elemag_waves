% Poisson's spot 

%% Part 1: 

clear all; close all; 

a = [4, 2, 1]; % mm
lambda = 633e-6; % nm 
k = 2*pi/lambda;

m = 8;

r_vec = -m:0.02:m-1; 

E = zeros(3, length(r_vec)); I = []; 

for j = 1:3   
    for i=1:length(r_vec)

        E(j, i) = 1i.*k.*Integr_superf(a(2), r_vec(i)); 

    end
end

figure(1)
plot(r_vec, E(1, :)); grid on; 

figure(2)
plot(r_vec, E(2, :)); grid on; 

figure(3)
plot(r_vec, E(3, :)); grid on;



%% Funció del codi:

function y = Integr_superf(a, r)

lambda = 633e-6; % nm 
k = 2*pi/lambda; 

d = 1000; % m d1 = d2 
n = 20;
L = 20;

R1 = sqrt(d.^2+r.^2); R2 = sqrt(d.^2+r.^2);

fun = @(rho) rho.*(1./(R1.*R2)).*exp(-1i.*k.*(R1+R2));

y = qcot(n, L, fun)-qclencurt(0, a, n, fun);

end




    




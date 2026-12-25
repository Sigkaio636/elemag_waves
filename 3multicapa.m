% Multicapa ones

clear all; close all;

% Valors de lamda: 

lambda = 0.6:.1:1.2; 

% Index i amplades: 

n = [2.32;  1.38]; d = [0.086; 0.145];
nf = 1.52; 

index = [1, zeros(1, 6), nf]; index(2:2:6) = n(1); index(3:2:7) = n(2); 
dist = zeros(1, 6); dist(1:2:end) = d(1); dist(2:2:end) = d(2); 

%% Segona secció: Impedància característica i constant de propagació: 

% Impedancia caracteristica de la linia de transmisió equivalent: 

% Els index de refracció equivalen a les impedàncies: 

Z = zeros (length(lambda),1);
Z_mod = zeros (length(lambda),1);
beta = zeros (1, length(lambda));

for j = 1:length(lambda)

    b = (2*pi) / lambda (j); beta(j) = b; 

    z_l = index(end);

for i = length(index)-1:-1:2

    z_o = index(i); 

    z_numer = z_l + 1i * z_o * tan(b * dist((i-1)));
    z_denom = z_o + 1i * z_l * tan(b * dist((i-1))); 

    z_in = z_o * (z_numer/z_denom);

    z_l = z_in; 

end 

Z(j) = z_in;

Z_mod (j) = norm (z_in); 

end 

figure(1)
plot(lambda, Z_mod,'o-', 'Color', [0.17, 0.63, 0.17], 'Linewidth', 1); grid on; title('Z_o(\lambda)')
xlabel('\lambda'); ylabel('Z_o'); 

%Markov-kejdor
clear 

n = input("antal kolumner i din matris: ");
m = input("antal rader i din matris: ");

A = zeros(m,n);

for ii=1:n
    kolumnvektor = input(sprintf("skriv %d:e kolumnvektorn: ", ii));
    A(:,ii) = kolumnvektor;
end

[V, D] = eig(A);
eigval = diag(D);

a = find(abs(eigval-1)<(1e-12), 1);
p_inf = V(:,a);
p_inf = p_inf/sum(p_inf);

eigval(a) = 0;
andra_eigval = max(eigval);

disp("Steady state vektorn är lika med: ")
disp(p_inf)

disp("Näst största egenvärdet är: ")
disp(andra_eigval)



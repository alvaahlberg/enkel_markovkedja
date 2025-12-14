%Markov-kejdor
clear 

%Skapar matrisen A
n = input("antal kolumner i din matris: ");
m = input("antal rader i din matris: ");

A = zeros(m,n);

for ii=1:n
    kolumnvektor = input(sprintf("skriv %d:e kolumnvektorn: ", ii));
    A(:,ii) = kolumnvektor;
end

%Kollar om matrisen är reguljär
for ii=1:100
    k = ii;
    D = mpower(A,k);
    B = all(D);
    if B == 1
        c = ii;
        break
    elseif k == 100
        c = 100;
        break
    end
end

if c == 100
    fprintf("\nA är förmodligen inte reguljär \n")
else
    text = "\nA är reguljär och m = %i \n";
    fprintf(text, c)
end

%Se var sannolikeheten är noll om A^t
k = input("\nEfter hur många tidsintervall \nvill du hitta noll-par? (A,B) \n" + ...
    "dvs, om man börjar i A är \nsannolikheten noll att man hinner till B \n" + ...
    "tid: ");
A_k = A^k;
[x,y] = find(A_k==0);

for ii=1:length(x)
    koord_0(:,ii) = [x(ii),y(ii)];
end

z = isempty(x);

if z == 1
    fprintf("\nDet finns inga sådana rum\n")
else
    z = length(koord_0);
    fprintf("\nDet finns %i sådana rum, de är: \n", z)
    disp(koord_0)
end

%Start på en plats vid t = 0, sannolikhet att komma tbx vid t=10?
t = input("\nEfter hur många tidsintervall vill du se \nsannolikheten att komma" + ...
    " tillbaka till samma rum? \n");
D = mpower(A,t);

for ii=1:n
    antal_rum(ii) = ii;
end

fprintf("Sannolikheten för rum: \n")

for s=1:n
    rum_start = antal_rum(s);
    for ii=1:n
        if ii==rum_start
            rum_nu(ii)=1;
        else
            rum_nu(ii)= 0;
        end
    end
    
    sann_vekt = D*transpose(rum_nu);
    p = sann_vekt(rum_start);
    fprintf("\n%i är %u", rum_start, p)
end

%Hitta steady state sann-vektorn
if c == 100
    fprintf("\nA är inte reguljär, perren-frobenius sats gäller ej\n")
else

    [V, W] = eig(A);
    eigval = diag(W);
    
    a = find(abs(eigval-1)<(1e-12), 1);
    p_inf = V(:,a);
    p_inf = p_inf/sum(p_inf);
    
    fprintf("\n\nSteady state vektorn är lika med: \n")
    disp(p_inf)
    
    [max_varde, max_index] = max(p_inf);
    fprintf("\nRummet störst sannolikhet att hamna i är: \n%i\n", max_index)
end
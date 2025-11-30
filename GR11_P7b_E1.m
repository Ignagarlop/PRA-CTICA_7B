function [x, t, C] = GR11_P7b_E1(L, T, N, M, Dm, cond_inicial, cc_izda, cc_dcha)

h = L/N;
k = T/M;
x = 0:h:L;
t = 0:k:T;

C = zeros(M+1,N+1);
r = (Dm*k)/(h^2);

C(1,:) = cond_inicial;
C(2:M+1,1) = cc_izda;
C(2:M+1,N+1) = cc_dcha;

for j = 1:M
    for i = 2:N
       C(j+1,i) = r*C(j,i-1) + (1-2*r) * C(j,i) + r*C(j,i+1);
    end
end

s=5;
new_C(1,:)=C(1,:)/cc_izda;
cuenta=fix((length(t)-1)/s);
for p=1:s
 new_C(p+1,:) = C(1+p*cuenta,:)/cc_izda;
end
clf; figure(1); plot(x,new_C);

xlabel('x (cm)');
ylabel('C/cc_izda');
title('Perfiles de concentración');
axis([0 0.05 0 1]);
end
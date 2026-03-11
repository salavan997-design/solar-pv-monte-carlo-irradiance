data = readmatrix("C:\Users\super\Downloads\3b9cbdcd649fbe08fdb48cb7caf77830\3b9cbdcd649fbe08fdb48cb7caf77830\32589_29.95_76.85_tmy.csv")
G = data(:,6);
eta = 0.18;
A = 10;
p = eta.*A.*G;
figure
subplot(2,1,1)
plot(p(1:24))
xlabel("hour of day")
ylabel("power output (W)")
title("solar power output for one day")
grid on
subplot(2,1,2)
plot(p)
xlabel("hour of the year")
ylabel("power output (w)")
title("solar power output of a year")
Energy = sum(p);
disp(["Total yearly energy: ",num2str(Energy)])

Gday = G(G>0);
Gnorm = Gday./max(Gday);
pd = fitdist(Gnorm,"Beta");
alpha = pd.a;
beta = pd.b;
N = 1000;
hours = length(G);
Pmc = zeros(hours,N);
for i = 1:N
       
     rand_factor = betarnd(alpha,beta,hours,1);
       rand_factor(G == 0) = 0;
    Grand = G.*rand_factor;
    Pmc(:,i) = eta .* A .* Grand;

end
Pavg = mean(Pmc,2);
figure
plot(Pavg)
xlabel("hour of the year")
ylabel("power output (w)")
title("solar power irradiation with uncertainity")
grid on

figure
plot(p,'b')
hold on
plot(Pavg,'r','LineWidth',1.5)

xlabel("hour of the year")
ylabel("power output (W)")
title("Deterministic vs Monte Carlo solar power")

legend("Original power","Monte Carlo expected power")
grid on
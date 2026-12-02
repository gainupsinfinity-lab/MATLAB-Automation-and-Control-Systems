%% 1. Ga(s) G(s) da Approcci e Sistemi parte 6 slide 21

% definizione e calcolo funzione di trasferimento Ga(s);

K=3.98;
T=0.0856;
num=K;
den=[T,1];
Ga=tf(num,den); % in alteranativa
Ga_tf =tf(3.98,[0.0856 1]); 

% definizione e calcolo funzione di trasferimento G(s);
T1=0.0856;
T2=0.0022;
Denominatore =conv([T1,1],[T2,1]);
Gs=tf(K,Denominatore);


% in alternativa 
s=tf('s');
Gs1= 3.98/(0.00018832*s^2 +0.0878*s + 1);

disp('--------------------------------');
disp('Funzione di Trasferimento (G(a) e G(s)');
disp(Ga_tf);
disp(Gs);
disp('--------------------------------');

%% 2. Calcolo Poli, Zeri ,Guadagno
disp('');
disp('---------------------------------');
disp('Analisi Parametri(Guadagno,Zeri,Poli):');

% G(s)
Guadagno_Gs=dcgain(Gs);
Zeri_Gs=zero(Gs);
Poli_Gs=pole(Gs);
T1=1/-(Poli_Gs(1)); % costante di Tempo = il reciproco del polo cambiato di segno
T2=1/-(Poli_Gs(2));
coeff_Num_Gs=Gs.Numerator{1};
coeff_Den_Gs=Gs.Denominator{1};
fprintf('\n --- Parametri per G(s) ---\n');
%fprintf('Guadagno : %.4f\n',Guadagno_Gs );
disp(['Guadagno: ',num2str(Guadagno_Gs')]);
disp('Zeri: Nessuno (Sistema di Tipo 0)');
disp(['Poli: ',num2str(Poli_Gs')]);
disp(['Costanti di Tempo:(T1:',num2str(T1),'), (T2:',num2str(T2),')']);
disp(['Coefficienti Numeratore: [',num2str(coeff_Num_Gs),']']);
disp(['Coefficienti Denominatore: [',num2str(coeff_Den_Gs),']']);

% Ga(s)
Guadagno_Ga=dcgain(Ga_tf);
Zeri_Ga=zero(Ga_tf);
Poli_Ga=pole(Ga_tf);
T_1= 1/-(Poli_Ga);
coeff_Num_Ga=Ga_tf.Numerator{1};
coeff_Den_Ga=Ga_tf.Denominator{1};

fprintf('\n --- Parametri per Ga(s) ---\n');
disp(['Guadagno: ',num2str(Guadagno_Ga')]);
disp('Zeri: Nessuno (Sistema di Tipo 0)');
disp(['Poli: ',num2str(Poli_Ga')]);
disp(['Costanti di Tempo:(T1:',num2str(T_1),')']);
disp(['Coefficienti Numeratore: [',num2str(coeff_Num_Ga),']']);
disp(['Coefficienti Denominatore: [',num2str(coeff_Den_Ga),']']);


%% 3. Risposta Allo Scalino e Grafici
t= 0:0.001:0.5;
figure('Name','Risposta alo scalino di ampiezza Unitaria');
% simulazione Risposte
[Y_Gs, t_Gs]=step(Gs,t);
[Y_Ga, t_Ga]=step(Ga_tf,t);

%Grafico Unico Risposta allo Scalino
subplot(2,1,1);
plot(t_Gs,Y_Gs,'k','LineWidth',2); % linea nera per Gs
hold on 
plot(t_Ga,Y_Ga,'b','LineWidth',2); % linea blu per Ga
title('Risposta allo scalino del sistema G(s) e del modello Ga(s)');
xlabel('Tempo (s)','FontSize',12,'FontWeight','bold');
ylabel('Uscita Y(t)','FontSize',12,'FontWeight','bold');
legend('G(s)','Ga(s)','Location','southeast');
grid on;

%Grafico Aggiuntivo per rappresentare lo scalino
subplot(2,1,2);
%size(t)
u=ones(size(t));
u(t<0)=0; % scalino è zero per t<0, mentre qui siamo con t >=0
plot(t,u,'r--','LineWidth',1.5);
title('Ingresso: Scalino di Ampiezza Unitaria');
xlabel('Tempo (s)','FontSize',12,'FontWeight','bold');
ylabel('Ampiezza Scalino U(t)','FontSize',12,'FontWeight','bold');
legend('U(t)','Location','southeast');
ylim([-0.1,1.1]);
grid on;

figure('Name','Plot singolo -Risposta alo scalino di ampiezza Unitaria');
plot(t_Gs,Y_Gs,'k','LineWidth',2); % linea nera per Gs
hold on 
plot(t_Ga,Y_Ga,'b','LineWidth',2); % linea blu per Ga
title('Risposta allo scalino del sistema G(s) e del modello Ga(s)');
xlabel('Tempo (s)','FontSize',16,'FontWeight','bold');
ylabel('Uscita Y(t)','FontSize',16,'FontWeight','bold');
legend('G(s)','Ga(s)','Location','southeast');





%% 4.Calcolo Valore Iniziale, Finale e di Regime

% Valore Inziale (t=0)
Valore_Inizale_Gs= Y_Gs(1);
Valore_Inizale_Ga= Y_Ga(1);

% Valore Finale (limite per t->infinito)
% Valore di Regime è dato dal teorema del Valore Finale

Valore_Regime_Gs=dcgain(Gs)* 1; % Scalino unitario di ampiezza =1
Valore_Regime_Ga= dcgain(Ga_tf) *1 ;

fprintf('\n---------------------------------');
fprintf('\n4.Valori Inziali,Finali e di Regime (per Scalino Unitario) :\n');
fprintf('\n----G(s)----\n');
fprintf('Valore Inziale (Y(0): %4f)\n',Valore_Inizale_Gs);
fprintf('Valore Finale/di Regime (limite t-> infinito)= %4f che è uguale al (Guadagno)\n', Valore_Regime_Gs);
fprintf('\n----Ga(s)----\n');
fprintf('Valore Inziale (Y(0): %4f)\n',Valore_Inizale_Ga);
fprintf('Valore Finale/di Regime (limite t-> infinito)= %4f che è uguale al (Guadagno)\n\n', Valore_Regime_Ga);
disp('------------------------------------')


%% 5.Grafico come da slide per Ga pag.17 
figure('Name','Risposta Normalizzata Ga(S)');
Tnorm=t/T;
ynorm=Y_Ga/Guadagno_Ga;
plot(Tnorm,ynorm,'b','LineWidth',2);
hold on
title('Replica Grafico Slide pag.17-Elementi di sensoristica e attuazione Parte 6')
xlabel('t/T','FontSize',12,'FontWeight','bold');
ylabel('Y/Gain','FontSize',12,'FontWeight','bold');
tangentNorm=Tnorm;
plot(Tnorm,tangentNorm,'k--',LineWidth=1);
ylim([0,1]);
xlim([0,max(6)]);
legend('Risposta Normalizzata Ga(s)','Tangente in Origine','Location','southeast');

%% 6. Tempo di Salita Ts-Rise Time-
%Tempo di salita dal 10% al 90% del Valore di regime

Y_Regime=Valore_Regime_Ga;
Y_10_percent= Y_Regime * 0.10;
Y_90_percent= Y_Regime * 0.90;

% Trovo l'indice del prime attraversamento 10%
idx_10=find(Y_Ga >=Y_10_percent,1,"first");
%Assegnazione del valore alla variabile t_10
t_10=t_Ga(idx_10);

% Trovo l'indice del prime attraversamento 90%
idx_90=find(Y_Ga >=Y_90_percent,1,"first");
%Assegnazione del valore alla variabile t_90
t_90=t_Ga(idx_90);

RiseTime=t_90-t_10;

% confronto con stepinfo

%info_Ga=stepinfo(Ga);
info_Ga=stepinfo(Ga_tf,'SettlingTimeThreshold',0.02,'RiseTimeLimits',[0.1,0.9]);
disp('----Visualizzazione Parametri StepInfo-----');
VisuainfoGa=stepinfo(Ga_tf);
disp(VisuainfoGa);
disp('-------------------------------------------');
disp('');

RiseTime_StepInfo=info_Ga.RiseTime;

fprintf('\n---------------------------------------');
fprintf('\n6. Tempo di Salita(Rise Time) per Ga(s):\n');
fprintf('TEMPO DI SALITA TS Calcolo Manuale: %.5fs\n',RiseTime);
fprintf('TEMPO DI SALITA TS da Stepinfo: %.5fs\n',RiseTime);
disp('[STESSO VALORE DI TEMPO DI SALITA]');
fprintf('Fine Esercizio  Control System Toolbox)\n\n')


%% 7. SIMULAZIONE SIMULINK PER Ga(s)


%assignin('base','Ga',Ga);
%Stop_Time=0.5;
%assign('base','Stop_Time',Stop_Time);


figure('Name','Simulation Ga(s) SIMULINK');
plot(out.yout{1}.Values)

figure('Name','Simulation With Scope SIMULINK');

plot(out.ScopeData.time,out.ScopeData.signals.values)

figure('Name','Simulation U(s) SIMULINK');
plot(out.ScopeDataIngresso.time,out.ScopeDataIngresso.signals.values)


























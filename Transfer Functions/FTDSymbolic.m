syms R L k j h s;

%% 1 Definizioni Matrice A, B, C, D
A= [-R/L,-k/L;k/j,-h/j];
B=[1/L,0;0,-1/j];
C=[1,0;0,1];
D=zeros(2);
I=eye(2);
disp('Matrice A:');
disp(A);
disp('Matrice B:');
disp(B);
disp('Matrice C:');
disp(C);

%% 2. I METODO VELOCE
disp('');
disp('------ I° METODO-----------------------');
G_1s= simplify(C*((s*I-A)^-1))*B +D;


disp('-----------------------------------------');

disp('Funzione di trasferimento G(s)= ');
disp(G_1s);
% determinante /polinomio caratteristico
det_s=simplify(det(s*I-A));
fprintf('\nDeterminante |sI -A|= \n');
disp(det_s);

% se volessi rappresentarlo come nell'esercizio 
% determinate 1/det_s
fprintf('\nDeterminante 1/|sI -A|= \n'); 
disp((1/det_s));

disp('-----------------------------------------');
disp('-----------------------------------------');

%% II METODO CON PASSAGGI
% 2.1 Calcolo Funzione di Trasferimento G(s) = C* inv(SI-A)*B + D
% 2.1 Calcolo (s*I -A)
disp('------ II° METODO con passaggi-----------------------');

sI= s* eye(size(A));
sI_minus_A=(s*I-A);
disp('Matrice (sI-A):');
disp(sI_minus_A);

% 2.2 Calcolo dell'inversa
inv_sI_minus_A= inv(sI_minus_A);
disp('Matrice inv(sI_minus_A):');
disp(inv_sI_minus_A);

% 2.2 Calcolo dell'inversa con ^-1
inv_sI_minus_A_1= (sI_minus_A)^-1;
disp('Matrice inv(sI_minus_A) ^-1:');
disp(inv_sI_minus_A_1);

% 2.3 Calcolo Funzione di Trasferimento G(s)
G_s= C* inv_sI_minus_A_1 *B +D;
G_s_simplified=simplify(G_s);

disp('--------------------------------------------------------');
disp('Funzione di Trasferimento G(s) :')
disp(G_s_simplified);


%% 3 Estrazione del determinante
landa =det(sI_minus_A); % landa(s)
landa_expanded=simplify(landa);
disp('-----------------------------------------------------------------');
disp(inv_sI_minus_A);
disp('Polinomio Caratterisctico landa(s):');
pretty(landa_expanded);
disp('--------------------------------------------------------------');
disp('Polinomio Caratterisctico landa(s) come da slide :');
landainv=simplify((landa_expanded)^-1); 
disp('ovvero,come da slide a moltiplicare la matrice divenuta scalare per determinare poi l"inversa:');
pretty(landainv);
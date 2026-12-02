fprintf('-------------------ANALISI DATI---------------\n\n');
disp('');
disp('-------RILEVAZIONE VALORE MINIMO E MASSIMO TEMPERATURE-----')
max_value=max(var1);
fprintf('\n [ Valore Massimo Assoluto  %.3f °C ]',max_value);
min_value=min(var1);
fprintf('\n [ Valore Minimo  Assoluto  %.3f °C ]\n',min_value);
disp('--------------------------------------');
disp('');


disp('Attenzione -(NaN) Not a Number- Rilevati saranno esclusi');
values_true=var1(~isnan(var1));
time_true=time(~isnan(var1));
disp('-------------------------------------------------------------------');
values_down_Zero=var1(find(var1 <=0));
values_excluse_max=values_down_Zero(find(values_down_Zero > min_value));
min_inf_down_Zero=min(values_excluse_max);
max_sup_down_zero=max(values_excluse_max);
values_exclude_secondMax_down=values_excluse_max(find(values_excluse_max > min_inf_down_Zero));
second_min_inf=min(values_exclude_secondMax_down);
second_min_sup=max(values_exclude_secondMax_down);
media_down=mean(values_exclude_secondMax_down);
mediana_down=median(values_exclude_secondMax_down);
dev_standard_down=std(values_exclude_secondMax_down);
m_inf=mode(values_exclude_secondMax_down);
disp('---- ANALISI VALORI MINIMI NEGATIVI RISPETTO AL VALORE ZERO -----')
fprintf('[Minimo Inferiore Relativo:°C - Massimo Superiore Relativo °C]\n');
disp(min_inf_down_Zero);disp(max_sup_down_zero);
disp('');
fprintf('-Escludendo gli ultimi 2 Valori negativi Minimi Assoluti :\n\n');
fprintf('1a) Limite Inferiore: min /max °C :\n');
disp(second_min_inf);disp(second_min_sup);
fprintf('2a) Temperatura media(TM):%.3f°C, mediana:%.3f°C, scostamendo rispetto a (TM):%.3f\n',media_down,mediana_down,dev_standard_down);
fprintf('3a) Valori di Temperatura negativa in media lungo il campionamento  %.3f°C \n',m_inf);
disp('------------------------------------------------------------------------------------')
values_up_Zero=var1(find(var1 > 0));
values_excluse_max_up=values_up_Zero(find(values_up_Zero < max_value));
min_inf_up_Zero=min(values_excluse_max_up);
max_sup_up_zero=max(values_excluse_max_up);
values_exclude_secondMax_up=values_excluse_max_up(find(values_excluse_max_up < max_sup_up_zero));
second_max_inf=min(values_exclude_secondMax_up);
second_max_sup=max(values_exclude_secondMax_up);
media_up=mean(values_exclude_secondMax_up);
mediana_up=median(values_exclude_secondMax_up);
dev_standard_up=std(values_exclude_secondMax_up);
m_sup=mode(values_exclude_secondMax_up);
disp('---- ANALISI VALORI MASSIMI POSITIVI RISPETTO AL VALORE ZERO ----')
fprintf('[Minimo Inferiore Relativo - Massimo Superiore Relativo]\n');
disp(min_inf_up_Zero);disp(max_sup_up_zero);
fprintf('-Escludendo gli ultimi 2 Valori positivi Massimi Assoluti\n\n');
fprintf('1b) Limite Superiore: min / max °C :\n');
disp(second_max_inf);disp(second_max_sup);
fprintf('2b) Temperatura media(TM):%.3f°C, mediana:%.3f°C, scostamendo rispetto a (TM):%.3f .\n',media_up,mediana_up,dev_standard_up);
fprintf('3b) Valori di Temperatura positiva in media lungo il campionamento  %.3f°C \n',m_sup);
fprintf('---------------------------------------------------------------\n\n');

disp('GRAFICO DISPONIBILE')
figure('Name','Visualizzazione dati File');
[mx,index]=max(var1);
[n,p]=size((var1));
t=datetime(time);
plot(t,var1,'MarkerSize',20,'LineWidth',5);
xlabel('Interval Temporal','FontSize',12,'FontWeight','bold');
ylabel('Temperature °C','FontSize',12,'FontWeight','bold');
legend('values°C/Time','Location','southeastoutside');
grid on
fprintf('\n ANALISI DATI TERMINATA ,PUOI VALUTARE DATI E GRAFICO DI RIFERIMENTO PER INSERIRE LE SOGLIE SUPERAMENTO LIMITE\n');
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi procedere con l"inserimento soglie e verificare i valori in superamento limite?(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    insert1=false;
    insert2=true;
    while true
        %try
            %acquisizione limiti
            ask_max= input('inserisci il valore massimo da monitorare= ','s');
            limite_max=str2double(ask_max);
             if isnan(limite_max) 
                disp('Inserisci un valore singolo !');
                continue;
             else 
                 insert1(true);
                 
             end
             break;
        
    end
    
    while true
        ask_min= input('inserisci il valore minimo da monitorare= ','s');
        limite_min=str2double(ask_min);
        if isnan(limite_min) 
            disp('Inserisci un valore singolo !');
            continue
        elseif limite_min > limite_max
             disp('Attenzione!! il limite minimo deve essere inferiore al limite massimo ');
             continue;
        else 
            insert2(true);
        end 
        break;
             
    end
    fprintf('\n Hai scelto le seguenti soglie: soglia minima= (%.3f)°C, soglia massima= (%.3f)°C \n',limite_min,limite_max);
    try
        treshold_exceeded_max=(find(values_true > limite_max));
        treshold_exceeded_min=(find(values_true  < limite_min));
        if isempty(treshold_exceeded_max) && isempty(treshold_exceeded_min)
            disp('[OK]: Nessun Evento di Superamento di soglie rilevato.');
        
        else
           disp('Attenzione Soglia');
        
    
            error('Attenzione evento di superamento limite soglia rilevata !!');
        end
    catch ME
        disp('*********ALLARME: VIOLAZIONE LIMITE SOGLIA RILEVATA*********')
        if ~isempty(treshold_exceeded_max)
            values_beyond_max=values_true(treshold_exceeded_max);
            time_values_beyond_max=time_true(treshold_exceeded_max);
            disp('------------SOGLIA LIMITE MASSIMO SUPERATA--------------');
            fprintf('---------------------------------------------------\n\n');
            fprintf('Valore Soglia Impostata: (%.4f)°C\n\n',limite_max);
            fprintf('Valori in eccesso:\n');
            for k=1:length(treshold_exceeded_max)
                fprintf('> %s: Valore: %.4f°C\n',time_values_beyond_max(k),values_beyond_max(k));
            end
            disp('----------------------------------------------------')
        end
        if ~isempty(treshold_exceeded_min)
            values_beyond_min=values_true(treshold_exceeded_min);
            time_values_beyond_min=time_true(treshold_exceeded_min);
            disp('--------SOGLIA LIMITE MINIMO SUPERATA-------------');
            fprintf('-----------------------------------------------\n\n');
            fprintf('Valore Soglia Impostata: (%.4f)°C\n\n',limite_min);
            fprintf('Valori in eccesso:\n');
            for k=1:length(treshold_exceeded_min)
                fprintf('> %s: Valore = %.4f\n',time_values_beyond_min(k),values_beyond_min(k));
            end
            disp('-------------------------------------------------------')
        end
        
    end
else
    disp('Operazione Annullata');
    return;
end


    
    





%fprintf('Dati disponibli no Nan %.3f, %s',values_true(:),string(time_true(:)));
unique(values_true);



t_start=datetime((time(1)),"InputFormat","dd-MMM-uuuu HH:mm:ss");
t_end=datetime((time(end)),"InputFormat","dd-MMM-uuuu HH:mm:ss");
Time=t_start:minutes(1):t_end;

% Generazione dei dati di Var1 (temperatura)
n_detected=length(time);
Var1=zeros(n_detected,1);
max(var1);
min(var1);
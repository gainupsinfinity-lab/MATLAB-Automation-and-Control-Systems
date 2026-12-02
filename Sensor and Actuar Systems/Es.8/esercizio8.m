%% 1.TEMPERATURA MEDIA No NaN
disp('CALCOLO TEMPERATURA MEDIA DEI 3 EDIFICI');
fprintf('-------------------------------------\n');
mediaTemp=mean(matr1,2,"omitmissing"); %omitnan
%MediaIstant=mean(diff(mediaTemp,2));
for k=1:length(time)
    idx=mediaTemp(k);
fprintf('Temperatura Media degli edifici ad ogni Istante di campionamento dei 3 Edifici: %s,(TM):%.4f°C (riga:%d) ,\n',time(k),mediaTemp(k),k);
end
disp('-------------------------------------------------------------------------------');
figure('Name','Grafico Media Temperatura ad ogni istante di campionamento');
plot(time,mediaTemp,'r','LineWidth',5);
xlabel('Period','FontSize',12,FontWeight='bold');
ylabel('Mean Temp/°C','FontSize',12,FontWeight='bold');
title('Temperatura media dei valori ad ogni istante di Campionamento');
%% 2.inserimento  Dati NaN
Matr1=matr1;
Matr1(100:105,1)=NaN;
Matr1(2000:2500,2)=NaN;
Matr1(90:100,3)=NaN;
MediaMatrNaN=mean(Matr1,2);
figure('Name','Grafico Media Temperatura con NaN ad ogni istante di campionamento ');
plot(time,MediaMatrNaN,'b','LineWidth',7);
xlabel('Period','FontSize',12,FontWeight='bold');
ylabel('Mean Temp/°C','FontSize',12,FontWeight='bold');
title('Temperatura media dei valori su ogni istante di Campionamento con NaN');


%% 3. Calcolo Passo di campionamento
    deltaTime=diff(time);  % durationArray (N-1)
    deltaVar1=diff(matr1);  % diff tra un valore e il precedente
    passo_atteso_sec=mode(seconds(deltaTime(~isnan(seconds(deltaTime))& seconds(deltaTime)>0)));  % utilizzato mediana del delta
    passo_atteso=seconds(passo_atteso_sec); % conversione in duration
    Passo_confermato=0;
    costanteCampionamento=false;
    control=true;
    resultNan=0;
    resultNaT=0;
    column1=0;
    column2=0;
    column3=0;
    fprintf('passo di campionamento atteso : %s\n',char(passo_atteso));
    disp('Inizio scorrimento di verfica.....');
    for i=1:length(time)
        if isnan(Matr1(i,1)) 
            fprintf(' **Notifiica  (NaN) COLONNA 1** a riga %d ,Data:%s.(Gestione di Not a Number(NaN) in var1)\n',i(1:end,1:end),string(time(i)));
            column1=Matr1(find(isnan(Matr1(:,1)))>0);
            a=length(column1)-1;
        end
                     
        if isnan(Matr1(i,2))
            fprintf(' **Notifiica  (NaN) COLONNA 2** a riga %d ,Data:%s.(Gestione di Not a Number(NaN) in var1)\n',i,string(time(i)));
            column2=Matr1(find(isnan(Matr1(:,2)))>0);
            b=length(column2)-1;
        end
        if isnan(Matr1(i,3)) 
            fprintf(' **Notifiica  (NaN) COLONNA 3** a riga %d ,Data:%s.(Gestione di Not a Number(NaN) in var1)\n',i(1:end,1:end),string(time(i)));
            column3=Matr1(find(isnan(Matr1(:,3)))>0);
            c=length(column3)-1;            
          
        end
         resultNan=a+b+c;
        if isnat(time(i))
            fprintf(' ** Notifica (NaT) in time a riga %d.(Gestione di NaT- Not a Time-)\n',i);
            resultNaT=sum(isnat(time(i)));
            try
                seconds(time(i));
            catch
                disp('   [TRY-CATCH] Notifica di errore gestita dopo rilevazione NaT.');
            end
            continue;
        end
        
        if i > 1
            delta_attuale=time(i)-time(i-1);
            if seconds(delta_attuale)~= seconds(passo_atteso)
                fprintf('**   NOTIFICA Campionamento Non Costante** a riga %d.\n',i);
                fprintf(' * Delta rilevato: %s. (Atteso: %s)\n',char(delta_attuale),char(passo_atteso));
                try 
                    if seconds(delta_attuale) > seconds(passo_atteso) * 2
                        error('VIOLAZIONE GRAVE: tempo di campionamento doppio del previsto');
                    end
                catch ME
                    disp(['   [TRY-CATCH] Messaggio di superamento gestito:' ME.message]);
                end
            else
                Passo_confermato=passo_atteso;
                costanteCampionamento=true;
            end    
        end
        %if ~ any(isnat(time(i)))
         %       disp('Non risultano Not a Time (NaT)');
        %end
    end
    if costanteCampionamento==true
        fprintf('[OK]: CAMPIONAMENTO ATTESO COSTANTE A %s: \n',Passo_confermato);
    end
    if isempty(resultNan)
        fprintf('Non Sono Stati trovati Nan in Var1 %s',resultNan);
    else
        fprintf('Trovati NAN: %d \n',resultNan);
    end
    if isempty(resultNaT)
       fprintf('Non Sono Stati trovati NaT in Var1 %s',resultNaT(i));
    else
        fprintf('Trovati NAT: %d \n',resultNaT);
    end
    %% 4. ALLARME SUPERAMENTO SOGLIA LIMITE MAX/MIN CON RELATIVE SOGLIE DI ATTENZIONE
    fprintf('-----------------------SECONDA FASE-------------------------------------\n\n')
    disp('-------RILEVAZIONE VALORE MINIMO E MASSIMO TEMPERATURE -----')
mediaMatr1=mean(Matr1,2,"omitnan"); % la media delle temperature tra i 3 edificial al netto dei NaN
deltamediaMatr1=diff(mediaMatr1); % media di campionamento tra i 2 istanti di periodi 
deltaTime=diff(time); % verifica il campionamento in qst caso a 1 minuto
TimeMatrix=time(2:end); % matrice 3000x1 associata alla media ci campionamento
disp(' Calcolata sulla Media delle Rilevazioni Temperature tra Edifici negli istanti di campionamento dei valori rilevati')
max_value=max(mediaMatr1);
fprintf(' Valore Massimo Assoluto %.3f °C\n',max_value);
min_value=min(mediaMatr1);
fprintf(' Valore Minimo Assoluto %.3f °C\n',min_value);
medium=mean(mediaMatr1);
fprintf(' Valore Temperatura Media %.3f °C\n',medium);
disp('--------------------------------------');
disp('');
figure('Name','Grafico Media Temperatura escludendo Valori NaN  ogni istante di campionamento ');
plot(TimeMatrix,deltamediaMatr1,'r','LineWidth',7);
xlabel('Istanti di Campionamento','FontSize',12,FontWeight='bold');
ylabel('DELTA Medio Campionamento ','FontSize',12,FontWeight='bold');
title('Temperatura media dei 3 edifici su ogni istante di Campionamento');


fprintf('\n ANALISI DATI TERMINATA ,PUOI VALUTARE DATI E GRAFICO DI RIFERIMENTO PER INSERIRE LE SOGLIE SUPERAMENTO LIMITE\n');

disp('------------------INSERIMENTO SOGLIA DI TEMPERATURA------------------------');
question=input('Vuoi procedere con l"inserimento soglie e verificare i valori in superamento limite?(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    
    insert1=false;
    insert2=false;
    insert3=false;
    insert4=false;
    
    while true
        ask_max= input('1) inserisci il valore Massimo come Soglia di superamento Massimo= ','s');
        limite_max=str2double(ask_max);
        if isnan(limite_max) 
            disp('Inserisci un valore singolo !');
            continue;
        else
            insert1(true);
        end
        
        while true 
            ask_max1= input('2) inserisci una soglia di attenzione Massima= ','s');
            attention=str2double(ask_max1);
            if isnan(attention) 
                disp('Inserisci un valore singolo !');
                continue;
            elseif attention >= limite_max
                disp('Attenzione: la soglia di attenzione deve essere minore di quella del superamento limite desiderato !')
                continue;
            else
                insert3(true);
            end
           break;
        end
         break; 
    end
    
    while true
        ask_min= input('3) inserisci il valore Minimo come Soglia di Superamento Minimo = ','s');
        limite_min=str2double(ask_min);
        if isnan(limite_min) 
            disp('Inserisci un valore singolo !');
            continue;
        elseif limite_min > limite_max 
            disp('Attenzione!! il limite minimo deve essere inferiore al limite massimo ');
            continue;
        elseif limite_min > attention || limite_min==attention
            disp('Attenzione!! il limite minimo non puo" essere maggiore o uguale alla soglia di attenzione massima ');
            continue;
        else
            insert2(true);
        end
        
        while true 
            ask_min1= input('4) inserisci una soglia di attenzione Minima= ','s');
            attention2=str2double(ask_min1);
            if isnan(attention2) 
                disp('Inserisci un valore singolo !');
                continue;
            elseif attention2 <= limite_min || attention2==limite_min
                disp('Attenzione: la soglia di attenzione deve essere minore di quella del superamento limite desiderato !')
                continue;
            elseif attention2 >= attention || attention2>=limite_max 
                disp('Attenzione: la soglia di attenzione minima non puo" essere maggiore o uguale alla soglia o limite massimo !')
                continue;
    
            else
                insert4(true);
            end
           break;
        end
         break;
    end
    fprintf('\n Hai scelto le seguenti soglie: soglia Superamento minima: %.3f°C, soglia Superamento massima: %.3f°C \n',limite_min,limite_max);
    fprintf('\n Hai scelto le seguenti soglie: soglia Attenzione minima: %.3f°C, soglia Attenzione massima: %.3f°C \n',attention2,attention);
    try 
         treshold_Attention_max=mediaMatr1(find(mediaMatr1 >=attention));
         valueIntoAttention1=treshold_Attention_max(find(treshold_Attention_max <limite_max));
         treshold_Attention_min=mediaMatr1(find(mediaMatr1 <=attention2));
         valueIntoAttention2=treshold_Attention_min(find(treshold_Attention_min >limite_min));
         if isempty(valueIntoAttention1) && isempty(valueIntoAttention2)
         disp('[OK]-NESSUN EVENTO DI SUPERAMENTO SOGLIA ATTENZIONE');
         
         else
             error('ATTENZIONE SUPERAMENTO SOGLIA DI ATTENZIONE');
         end
         
    catch ME
        disp('*** Superamento Soglia di Attenzione impostata ***')
        if ~isempty(valueIntoAttention1)
            disp("SUPERAMENTO SOGLIA ATTENZIONE MASSIMA")
            fprintf('________________________________________\n');
            valuesintro1=valueIntoAttention1;
            fprintf('Valore Soglia di Attenzione Massima impostata: %.4f°C || limite Max da non superare: %.4f°C\n',attention,limite_max);
            for k=1:length(valuesintro1)
                time_values= time(find(~isnan(valuesintro1)));
                fprintf('\n > %s: Valore: %.4f°C (n°%d)\n',string(time_values(k)),valuesintro1(k),k);
                
            end
            
            disp('--------------------------------------------------------');
        end
        if ~isempty(valueIntoAttention2)
            disp("SUPERAMENTO SOGLIA ATTENZIONE MINIMA")
            fprintf('________________________________________\n');
            valuesintro2=valueIntoAttention2;
            fprintf('Valore Soglia di Attenzione minima impostata: %.4f°C || limite Min da non superare: %.4f°C\n',attention2,limite_min);
            for k=1:length(valuesintro2)
            time_values= time(find(~isnan(valuesintro2)));
            fprintf('\n > %s: Valore: %.4f°C (n°%d)\n',string(time_values(k)),valuesintro2(k),k);
            end
            disp('--------------------------------------------------------');
        end

    end
    try 
        treshold_exceeded_max=(find(mediaMatr1 > limite_max));
        treshold_exceeded_min=(find(mediaMatr1  < limite_min));
        if isempty(treshold_exceeded_max) && isempty(treshold_exceeded_min)
            disp('[OK]: NESSUN EVENTO DI SUPERAMENTO LIMITE RILEVATO.');
        else
            error('ATTENZIONE SUPERAMENTO SOGLIA LIMITE');
        end
    catch Me
        disp('**********ALLARME: VIOLAZIONE SUPERAMENTO LIMITE RILEVATA***********')
        disp('*********ALLARME: VIOLAZIONE LIMITE SOGLIA RILEVATA*********')
        if ~isempty(treshold_exceeded_max)
            values_beyond_max=mediaMatr1(treshold_exceeded_max);
            time_values_beyond_max=time(treshold_exceeded_max);
            disp('------------ LIMITE MASSIMO SUPERATO--------------');
            fprintf('---------------------------------------------------\n\n');
            fprintf('Valore LIMITE MAX Impostato: %.4f°C\n\n',limite_max);
            fprintf('Valori in eccesso:\n');
            for k=1:length(treshold_exceeded_max)
                fprintf('> %s: Valore: %.4f°C (n°%d)\n',time_values_beyond_max(k),values_beyond_max(k),k);
            end
            disp('-------------------------------------------------------------')
        end
         if ~isempty(treshold_exceeded_min)
            values_beyond_min=mediaMatr1(treshold_exceeded_min);
            time_values_beyond_min=time(treshold_exceeded_min);
            disp('--------SOGLIA LIMITE MINIMO SUPERATO-------------');
            fprintf('---------------------------------------------------\n\n');
            fprintf('Valore LIMITE MIN Impostato: %.4f°C\n\n',limite_min);
            fprintf('Valori in eccesso:\n');
            for k=1:length(treshold_exceeded_min)
                fprintf('> %s: Valore: %.4f (n°%d)\n',time_values_beyond_min(k),values_beyond_min(k),k);
            end
            disp('-------------------------------------------------------------')
        end
    end
    %ispTable=table(string(time_values),string(valuesintro1));
    %disp(dispTable);
    [time_values,valuesintro1]=readvars('outages.csv',"TextType","string");
   


       
else
    disp('Operazione Anullata');
end
%% 5. ALLARME ROC TEMPERATURA MEDIA 3 EDIFICI/COLONNE
fprintf('\n----ALLARME ROC----CALCOLTATA SU MEDIA TEMEPERATURA DEI 3 EDIFICI RISPETTO ALLA VARIAZIONE MEDIA (MEDIAN) PER ISTANTE DI CAMPIONAMENTO ---- \n')
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi verificare se esistono violazioni al superamaneto del limite variazione velocita ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    deltaVardiff=diff(mediaMatr1);
    timeDelta=time(2:end);
    insert1=false;
    insert2=true;
    allarm_rocCopy=[];
   
    while true
        ask_max= input('Inserisci la soglia Max di tolleranza positiva = ','s');
        threshold_positive=str2double(ask_max);
        if isnan(threshold_positive)
            disp('Inserisci un valore singolo !');
            continue;
        elseif threshold_positive <= 0
            disp('Inserire un valore maggiore di zero !')
            continue;
        else
            insert1(true);
        end
        break;
        
    end
    
    while true
        ask_min= input('Inserisci la soglia Max di tolleranza negativa = ','s');
        threshold_negative=str2double(ask_min);
        if isnan(threshold_negative) 
            disp('Inserisci un valore singolo !');
            continue
        elseif threshold_negative >= 0
             disp('Inserire un valore minore di zero !')
             continue;
        else 
            insert2(true);
        end 
        break;
             
    end
    deltaTime_sec=seconds(diff(time));
    deltaTime_sec_true=deltaTime_sec(~isnan(deltaTime_sec)) & deltaTime_sec >0;
    deltamedio_sec=median(deltaTime_sec_true);
    fprintf('\n Delta Medio di campionamento (benchmark Mediana): %.2f secondi.\n',deltamedio_sec)
    disp('INIZIO SCORRIMENTO');
    allarm_Roc=[];
    for i=1:length(deltaVardiff)
        delta_values=deltaVardiff(i);

        date_hour=timeDelta(i);

        try
            if isnat(date_hour)
                error('Nat -Not a Time Rilevato. Impossibile valutare la variazione.');
            end

            if isnan(delta_values)
                error('Nan - Not a Number rilevato. Impossibile valutare l"allarme.');
            end
        catch ME
            fprintf('Errore gestito a riga %d: %s\n',i+1,ME.message);
            continue;
        end
        if delta_values > threshold_positive
            fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIE POSITIVA** a %s(Riga %d)\n',(date_hour),i+1);
            fprintf('Varazione Rilevata:+%.4f | Soglia Max:+%.4f\n',(delta_values(:)),threshold_positive);
            allarm_Roc=[allarm_Roc;i+1];
            allarm_rocCopy=allarm_Roc;
        elseif delta_values < threshold_negative
            fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIE NEGATIVA** a %s(Riga:%d)\n',(date_hour),i+1);
            fprintf('Varazione Rilevata:%.4f | Soglia Max:%.4f\n',delta_values,threshold_negative);
            allarm_Roc=[allarm_Roc;i+1];
            allarm_rocCopy=allarm_Roc;

        end
        
    end
    fprintf('\n Trovati Numero= %d Allarmi RoC (Rate of Change)\n',length(allarm_rocCopy));
    fprintf('Operazione Completata')

    
else
    disp('Operazione Annullata');
end
%% 6. ALLARME ROC PRENDENDO COME RIFERIMENTO LA VARIAZIONE DELTA PER SECONDO

fprintf('\n----ALLARME ROC----CALCOLTATA SU MEDIA TEMEPERATURA DEI 3 EDIFICI RISPETTO ALLA VARIAZIONE PER SECONDO TRA 2 ISTANTI DI CAMPIONAMENTO? \n')
fprintf('\n-----------------------------------------------------------\n');
deltaVardiff=diff(mediaMatr1);
timeDeltaMatrix=time(2:end);
deltaVar1=deltaVardiff;
timeDelta_minut=diff((time));
timeDelta=seconds(timeDelta_minut);
Roc=deltaVar1./timeDelta;
walk_minutes=minutes(1);
if all(timeDelta_minut==walk_minutes)
    disp('- Passo di campionamento rilevato ** Costante a 1 minuto (60 sec) **');
else
    disp(' ATTENZIONE: Passo di campionamento non costante o con valori Nat/Nan\n');
end
meanRoc=mean(Roc);
minRoc=min(Roc);
maxRoc=max(Roc);
fprintf('variazione media per secondo: %.4f\n',meanRoc);
fprintf('Variazione minima per secondo: %.4f\n',minRoc);
fprintf('Variazione massima per secondo: %.4f\n',maxRoc);
question=input('Vuoi verificare se esistono violazioni al superamaneto del limite variazione velocita ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    insert1=false;
    insert2=true;
   
    while true
        disp('(Valore Max: 0.001)');
        ask_max= input('Inserisci la soglia Max di tolleranza positiva = ','s');
        threshold_positive=str2double(ask_max);
        RocMaxInput=0.001;
        if isnan(threshold_positive)
            disp('Inserisci un valore singolo !');
            continue;
        elseif threshold_positive <= 0 
            disp('Inserire un valore maggiore di zero !')
            continue;
        elseif threshold_positive < RocMaxInput
            disp('Attenzione Inserici un valore maggiore o uguale a 0.001');
            continue;
        else
            insert1(true);
        end
        break;
        
    end
    
    while true
        disp('(Valore Min: -0.001)');
        ask_min= input('Inserisci la soglia Max di tolleranza negativa = ','s');
        threshold_negative=str2double(ask_min);
        RocMaxInput=-0.0010;
        if isnan(threshold_negative) 
            disp('Inserisci un valore singolo !');
            continue
        elseif threshold_negative >= 0
             disp('Inserire un valore minore di zero !')
             continue;
        elseif threshold_negative > RocMaxInput
            disp('Attenzione Inserici un valore maggiore o uguale a -0.001');
            continue;
        else 
            insert2(true);
        end 
        break;
             
    end
    try
        Values_Beyond_positive=find(Roc >threshold_positive);
        Values_Beyond_negative=find(Roc<threshold_negative);
        if isempty(Values_Beyond_positive) 
            disp('[OK]: Nessunu Evento RoC per valori Positivi');
        else
            disp('ATTENZIONE ALLARME');
            error('****EVENTO RoC*****');
        end
        if isempty(Values_Beyond_negative) 
            disp('[OK]: Nessunu Evento RoC per valori Negativi');
         
        else
            disp('ATTENZIONE ALLARME');
            error('****EVENTO RoC*****');
        end
        
    
    catch ME
        if ~isempty(Values_Beyond_positive)
            values_Roc=Roc(Values_Beyond_positive);
            date_hour=timeDeltaMatrix(Values_Beyond_positive);
            fprintf('--------------SOGLIA POSITIVA SUPERATA----------------------\n\n')
            for i=1:length(Values_Beyond_positive)
                date=date_hour(i);
                fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIA POSITIVA** (2 Istanti di Periodo) %s(Riga %d) \n',(date),Values_Beyond_positive(i));
                fprintf('n° Allarme Rate Of Change Trovati:(%d)\n',(i));
                fprintf('Varazione Rilevata:+%.4f | Soglia Max:+%.4f\n\n',values_Roc(i),threshold_positive);  
             
            end
            figure('Name','OUT LIMIT POS');
              plot(date_hour,values_Roc,LineWidth=2,LineStyle="--",Marker="diamond",MarkerIndices=1:length(values_Roc));
              ylabel('Out MAX LIMIT','FontSize',12,'FontWeight','bold');
              xlabel('Time','FontSize',12,'FontWeight','bold');
              title('Valori oltre il limite Positivo');
        end
        if ~isempty(Values_Beyond_negative)
            values_Roc_neg=Roc(Values_Beyond_negative);
            date_hour=timeDeltaMatrix(Values_Beyond_negative);
            fprintf('--------------SOGLIA NEGATIVA SUPERATA----------------------\n\n')
            for i=1:length(Values_Beyond_negative)
                date=date_hour(i);
                disp('Intervallo');
                fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIA NEGATIVA** %s(Riga %d) \n',(date),Values_Beyond_negative(i));
                fprintf('- n° Allarme Rate Of Change Trovati: (%d)\n',(i));
                fprintf('Varazione Rilevata:%.4f | Soglia Max:+%.4f\n\n',values_Roc_neg(i),threshold_negative);   
               % AllarmeRoc=[false;(Roc >threshold_positive)|(Roc<threshold_negative)];
             
            end
            figure('Name','OUT LIMIT NEG');
            plot(date_hour,values_Roc_neg,LineWidth=2,LineStyle="--",Marker="diamond",MarkerIndices=1:length(values_Roc_neg));
            ylabel('Out MAX LIMIT','FontSize',12,'FontWeight','bold');
            xlabel('Time','FontSize',12,'FontWeight','bold');
            title('Valori oltre il limite Negativo');
            disp('-----------------------------------------------------------------------')
        end


    end
    fprintf('Operazione Completata')
 
else
    disp('Operazione Annullata');
end
%% 7. ALARM FREEZING SULLA MEDIA DELLE 3 TEMEPERATURE/EDIFICI
fprintf('\n----VERIFICA ALLARME FREEZING---- \n')
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi verificare Allarme Freezing con Soglia sulla media Temepratura dei 3 edifici? ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    Matr1_Diff_Media=diff(mediaMatr1);
    find_value_cost=mediaMatr1(find (Matr1_Diff_Media==0));
    if  ~isempty(find_value_cost)
        fprintf('****NOTIFICA*** PROBABILE ALLARME FREEZING ! Valori costanti tra gli istanti di campionamento')
    else
        fprintf('[OK]:NESSUN VALORE NON COSTANTE SUL CAMPIONAMENTO MEDIO DEGLI EDIFICI\n');
            
    end
    fprintf('----------------------------------------------------------------\n');
    DeltaMatrF=diff(mediaMatr1);
    DeltaTimeF=diff(time);
    while true
        ask_min= input('Inserisci il limite minimo di Variazione = ','s');
        limiteFreezing=str2double(ask_min);
        if isnan(limiteFreezing) || isempty(limiteFreezing)
            disp('Inserisci un valore singolo !');
            continue;
        end
        for i=1:length(DeltaMatrF)
            var_prec=mediaMatr1(i);
            var_curr=mediaMatr1(i+1);
            delta=DeltaMatrF(i);
            date_hours=time(i+1);
            try
                if isnat( date_hours)
                    error('NaT (Not a Time): Impossibile Valutare l" Allarme.');
                end
            catch ME
                fprintf('[TRY-CATCH]: Errore gestito a riga %d: %s\n',i+1,ME.message);
                continue;
            end
            if abs(delta) <=limiteFreezing
                fprintf('++NOTIFICA FREEZING++ a %s.\n',string(date_hours));
                fprintf('Variazione:%.5f | Limite Freezing: %.5f (valore costante rilevato)\n',delta,limiteFreezing);
            end
            if var_prec~=0
                percent_change=(delta/var_prec) * 100;
                if abs(abs(percent_change) -0.01) < 0.0001
                    fprintf('***NOTIFICA VARIAZIONE MINIMA a %s.\n', string(date_hours));
                    fprintf('Variazione Percentuale: %.4f%% (Variazione minima di 0.01%%)\n',percent_change);
                end
            end
         end
         fprintf('\nScorrimento e analisi Allerme sulla Media Temperature completati.\n');
         break;
    end
else
    disp('Operazione Annullata');
    
end
%% 8. ALLARME FREEZING PER EDIFICIO/ PER COLONNA
fprintf('\n---------------------------------------------------------------------------------\n');
question=input('Vuoi verificare Allarme Freezing per campionamento su ogni Edificio con soglia ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    Matr1_Diff=[zeros(1,3);diff(Matr1)];
    if sum(Matr1_Diff==0,2)>=2 % se 2 colonne su 3 sono true
        fprintf('****NOTIFICA*** PROBABILE VALORI FREEZING ! Su uno dei Rilevatori degli edifici\n');
    else
        fprintf('[OK]:NON SEMBRA ESSERCI VALORI FREEZING IN EVIDENZA\n');
    end
    while true
        disp('---------------------------------------------------------------------------------------------')
        fprintf('SELEZIONA L"EDIFICIO CHE VUOI VISUALIZZARE PER ALLARME FREEZING CON INSERIMENTO SOGLIA:\n');
        fprintf('1: EDIFICIO primo\n');
        fprintf('2: EDIFICIO secondo\n');
        fprintf('3  EDIFICIO terzo\n');
        fprintf('Premere Invio per uscire o ');
        choice_columns=input('Inserisci il n° di Edificio  =  ');
        if ~ismember(choice_columns,1:3)
            disp('ERRORE: scelta colonna non valida');
        return;
        elseif isempty(choice_columns)
            break;
        end
        switch choice_columns
            case 1
                Matr1_Valid=(Matr1(:,1));
                time(30:50,1)=NaT;  % vrificato passo campionamento noN costante se NAT.
                deltaMatr1_Valid=diff(Matr1_Valid);
                deltaTime1=diff(time);
                walk_minute=minutes(1);
                if all(deltaTime1==walk_minute)
                    fprintf('\n-------------------------------------------------------------------\n')
                    
                    fprintf('\n Passo di Campionamento Primo Edificio rilevato**Costante a 1 minuto***.\n');
                else
                    fprintf('\n ATTENZIONE: Passo di Campionamento rilevato non costante o con Valori Not A Time.\n');
                end
                disp('L" associazione tra Data e Valori è gestita nello scorrimento riga per riga ');
                fprintf('\n-------------------------------------------------------------------\n')
                for i=1:length(deltaMatr1_Valid)
                            var_prec=Matr1_Valid(i);
                            var_curr=Matr1_Valid(i+1);
                            delta=deltaMatr1_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                end
                fprintf('\n---------------------------------------------------------------------------------\n');
                question=input('Vuoi proseguire con inserimento soglia Edificio 1 per Allarme Freezing ? "(S/N): ','s');
                fprintf('--------------------------------------------------------------\n');
                if strcmpi(question,'S')
    
                    while true
                        ask_min= input('Inserisci il limite minimo di Variazione = ','s');
                        limiteFreezing1=str2double(ask_min);
                        if isnan(limiteFreezing1) || isempty(limiteFreezing1)
                        disp('Inserisci un valore singolo !');
                        continue;
                        end
                        for i=1:length(deltaMatr1_Valid)
                            var_prec=Matr1_Valid(i);
                            var_curr=Matr1_Valid(i+1);
                            delta=deltaMatr1_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                    
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                            
                        
                            if abs(delta) <= limiteFreezing1
                                try
                                    if isnat(data_ora)
                                        a=('NoT a Time');
                                        disp('IS NAT : NON RILEVATO %s',a);
                                        continue;
                                    end
                                    fprintf('++NOTIFICA FREEZING++ data: %s \n',string(data_ora));
                                    fprintf('Variazione:%.5f | Limite Freezing: %.5f (valore costante rilevato)\n',delta,limiteFreezing1);
                                    
                                catch
                                end 
                                %else 
                            %    disp('[OK]:NESSUN EVENTO ALARM FREEZING');
                            end
                            if var_prec~=0
                                percent_change=(delta/var_prec) * 100;
                                if abs(abs(percent_change)-0.01)<0.0001
                                    fprintf('**Variazione Minima data: %s.\n', string(data_ora));
                                    fprintf('Variazione Percentuale: %.4f%% (Variazione Minima 0.01)\n',percent_change);
                                end
                            end
                        end
                        break;
                    end
                else
                    disp('');
                end
            case 2
                Matr2_Valid=(Matr1(:,2));
                %time(30:50,1)=NaT;  % verificato passo campionamento noN costante se NAT.
                deltaMatr2_Valid=diff(Matr2_Valid);
                deltaTime2=diff(time);
                walk_minute=minutes(1);
                if all(deltaTime2==walk_minute)
                    fprintf('\n-------------------------------------------------------------------\n')
                    fprintf('\n Passo di Campionamento sul Secondo Edificio rilevato**Costante a 1 minuto***.\n');
                else
                    fprintf('\n ATTENZIONE: Passo di Campionamento rilevato non costante o con Valori Not A Time.\n');
                end
                disp('L" associazione tra Data e Valori è gestita nello scorrimento riga per riga ');
                fprintf('\n-------------------------------------------------------------------\n')
                for i=1:length(deltaMatr2_Valid)
                            var_prec=Matr2_Valid(i);
                            var_curr=Matr2_Valid(i+1);
                            delta=deltaMatr2_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                end
                fprintf('\n---------------------------------------------------------------------------------\n');
                question=input('Vuoi proseguire con inserimento soglia Edificio 2 per Allarme Freezing ? "(S/N): ','s');
                fprintf('--------------------------------------------------------------\n');
                if strcmpi(question,'S')
    
                    while true
                        ask_min= input('Inserisci il limite minimo di Variazione = ','s');
                        limiteFreezing2=str2double(ask_min);
                        if isnan(limiteFreezing2) || isempty(limiteFreezing2)
                        disp('Inserisci un valore singolo !');
                        continue;
                        end
                        for i=1:length(deltaMatr2_Valid)
                            var_prec=Matr2_Valid(i);
                            var_curr=Matr2_Valid(i+1);
                            delta=deltaMatr2_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                            
                        
                            if abs(delta) <= limiteFreezing2
                                try
                                    if isnat(data_ora)
                                        a=('NoT a Time');
                                        disp('IS NAT : NON RILEVATO %s',a);
                                        continue;
                                    end
                                    fprintf('++NOTIFICA FREEZING++ data: %s:\n',string(data_ora));
                                    fprintf('Variazione:%.5f | Limite Freezing: %.5f (valore costante rilevato)\n',delta,limiteFreezing2);
                                    
                                catch
                                end
                                %else 
                            %    disp('[OK]:NESSUN EVENTO ALARM FREEZING');
                             end
                            if var_prec~=0
                                percent_change=(delta/var_prec) * 100;
                                if abs(abs(percent_change)-0.01)<0.0001
                                    fprintf('**Variazione Minima data: %s.\n', string(data_ora));
                                    fprintf('Variazione Percentuale: %.4f%% (Variazione Minima 0.01)\n',percent_change);
                                end
                            end
                        end
                        break;
                    end
                else
                    disp('');
                end
            case 3
                Matr3_Valid=(Matr1(:,3));
                %time(30:50,1)=NaT;  % verificato passo campionamento noN costante se NAT.
                deltaMatr3_Valid=diff(Matr3_Valid);
                deltaTime3=diff(time);
                walk_minute=minutes(1);
                if all(deltaTime3==walk_minute)
                    fprintf('\n-------------------------------------------------------------------\n')
                    fprintf('\n Passo di Campionamento sul Terzo Edificio rilevato**Costante a 1 minuto***.\n');
                else
                    fprintf('\n ATTENZIONE: Passo di Campionamento rilevato non costante o con Valori Not A Time.\n');
                end
                disp('L" associazione tra Data e Valori è gestita nello scorrimento riga per riga ');
                    fprintf('\n------------------------------------------------------------------------\n')
                for i=1:length(deltaMatr3_Valid)
                            var_prec=Matr3_Valid(i);
                            var_curr=Matr3_Valid(i+1);
                            delta=deltaMatr3_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                end
                fprintf('\n---------------------------------------------------------------------------------\n');
                question=input('Vuoi proseguire con inserimento soglia Edificio 3 per Allarme Freezing ? "(S/N): ','s');
                fprintf('--------------------------------------------------------------\n');
                if strcmpi(question,'S')
    
                    while true
                        ask_min= input('Inserisci il limite minimo di Variazione = ','s');
                        limiteFreezing3=str2double(ask_min);
                        if isnan(limiteFreezing3) || isempty(limiteFreezing3)
                        disp('Inserisci un valore singolo !');
                        continue;
                        end
                        for i=1:length(deltaMatr3_Valid)
                            var_prec=Matr3_Valid(i);
                            var_curr=Matr3_Valid(i+1);
                            delta=deltaMatr3_Valid(i);
                            data_ora=time(i+1);
                            try
                                if isnan(delta)
                                    error('****NOTIFICA**** NaN -Not a Number- nella Variazione impossibile Valutare l"allarme');
                                end
                                if isnat(data_ora)
                                error('****NOTIFICA**** NaT-Not a Time- nella Variazione impossibile Valutare l"allarme')
                                end
                            catch ME
                                fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
                            end
                            
                        
                            if abs(delta) <= limiteFreezing3
                                try
                                    if isnat(data_ora)
                                        a=('NoT a Time');
                                        disp('IS NAT : NON RILEVATO %s',a);
                                        continue;
                                    end
                                    fprintf('++NOTIFICA FREEZING++ data: %s:\n',string(data_ora));
                                    fprintf('Variazione:%.5f | Limite Freezing: %.5f (valore costante rilevato)\n',delta,limiteFreezing3);
                                    
                                catch
                                end
                            %else 
                            %    disp('[OK]:NESSUN EVENTO ALARM FREEZING');
                            end
                            if var_prec~=0
                                percent_change=(delta/var_prec) * 100;
                                if abs(abs(percent_change)-0.01)<0.0001
                                    fprintf('**Variazione Minima data: %s.\n', string(data_ora));
                                    fprintf('Variazione Percentuale: %.4f%% (Variazione Minima 0.01)\n',percent_change);
                                end
                            end
                        end
                        break;
                    end
                else
                    disp('');
                end
        end
            
    end


else 
    disp('Operazione Anullata');
end
%% FINE
 
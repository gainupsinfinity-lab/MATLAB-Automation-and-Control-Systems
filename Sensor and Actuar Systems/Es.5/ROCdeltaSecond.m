fprintf('\n----ALLARME ROC----CALCOLTATA  RISPETTO ALLA VARIAZIONE PER SECONDO TRA 2 ISTANTI DI CAMPIONAMENTO? \n')
fprintf('\n-----------------------------------------------------------\n');
deltaVardiff=diff(var1);
deltaVar1=deltaVardiff;
timeDeltaMatrix=time(2:end);
timeDelta_minut=diff((time));
timeDelta=seconds(timeDelta_minut);
Roc=deltaVar1./timeDelta;      % variazione per secondo
walk_minutes=minutes(1);
if all(timeDelta_minut==walk_minutes)
    disp('- Passo di campionamento rilevato ** Costante a 1 minuto **');
else
    disp(' ATTENZIONE: Passo di campionamento non costante o con valori Nat/Nan\n');
end
meanRoc=mean(Roc);
minRoc=min(Roc);
maxRoc=max(Roc);
fprintf('variazione media per secondo: %.4f\n',meanRoc);
fprintf('Variazione minima per secondo: %.4f\n',minRoc);
fprintf('Variazione massima per secondo: %.4f\n',maxRoc);
figure('Name','DELTA DI VARIAZIONE PER SECONDO');
plot(timeDeltaMatrix,Roc,LineWidth=5);
xlabel('Time','FontSize',12,'FontWeight','bold');
ylabel('DELTA * secondo',FontSize=12,FontWeight='bold');
question=input('Vuoi verificare se esistono violazioni al superamaneto del limite variazione velocita ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    insert1=false;
    insert2=true;
   
    while true
        ask_max= input('Inserisci la soglia Max di tolleranza positiva (min 0.001) = ','s');
        threshold_positive=str2double(ask_max);
        RocMaxInput=0.001; %variare a 0.0009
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
        ask_min= input('Inserisci la soglia Max di tolleranza negativa (min 0.001) = ','s');
        threshold_negative=str2double(ask_min);
        RocMaxInput=-0.0008;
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
        Values_Beyond_positive=find(Roc > threshold_positive);
        Values_Beyond_negative=find(Roc < threshold_negative);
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
                disp('Intervallo');
                fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIA POSITIVA** (2 Istanti di Periodo) %s(Riga %d) \n',(date),Values_Beyond_positive(i));
                fprintf('n° Allarme Rate Of Change Trovati: (%d)\n',(i));
                fprintf('Varazione Rilevata:+%.4f | Soglia Max:+%.4f\n\n',values_Roc(i),threshold_positive);   %threshold_positive);
               % AllarmeRoc=[false;(Roc >threshold_positive)|(Roc<threshold_negative)];
             
            end
              figure('Name','OUT LIMIT POS');
              plot(date_hour,values_Roc,LineWidth=2,LineStyle="--",Marker="diamond",MarkerIndices=1:length(values_Roc));
              ylabel('Out MAX LIMIT','FontSize',12,'FontWeight','bold');
              xlabel('Time','FontSize',12,'FontWeight','bold');
              title('Valori oltre il limite Positivo');

            disp('-----------------------------------------------------------------------')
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
                fprintf('Varazione Rilevata:%.4f | Soglia Max:%.4f\n\n',values_Roc_neg(i),threshold_negative);   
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
else
    disp('Operazione Annullata');
    return;
end

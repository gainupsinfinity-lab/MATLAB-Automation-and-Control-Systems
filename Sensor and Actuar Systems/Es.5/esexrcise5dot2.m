%%1, RoC ed Inserimento Soglie
fprintf('\n----ROC----\n')
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi verificare se esistono violazioni al superamaneto del limite variazione velocita ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')
    deltaVardiff=diff(var1); %% delta tra 2 valori
    deltaVar1=deltaVardiff;
    timeDelta=time(2:end);  % tra 2 istanti e matr a N-1
    insert1=false;
    insert2=true;
   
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
    %% 2. Verifica Campionamento se Costante
    deltaTime_sec=seconds(diff(time));
    deltaTime_sec_true=deltaTime_sec(~isnan(deltaTime_sec)) & deltaTime_sec >0;
    deltamedio_sec=median(deltaTime_sec_true);
    fprintf('\n Delta Medio di campionamento (benchmark Mediana): %.2f secondi.\n',deltamedio_sec)
    disp('INIZIO SCORRIMENTO');
    %% 3.Logica RoC
    allarm_Roc=[];
    for i=1:length(deltaVar1)
        delta_values=deltaVar1(i);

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
            fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIE POSITIVA** a %s(Riga %d\n',(date_hour),i+1);
            fprintf('Varazione Rilevata:+%.4f | Soglia Max:+%.4f\n',(delta_values(:)),threshold_positive);
            allarm_Roc=[allarm_Roc;i+1];
            allarm_rocCopy=allarm_Roc;
        elseif delta_values < threshold_negative
            fprintf('*****ALLARME VIOLAZIONE LIMITE DI VELOCITA SU SOGLIE NEGATIVA** a %s(Riga %d\n',(date_hour),i+1);
            fprintf('Varazione Rilevata:%.4f | Soglia Max:%.4f\n',delta_values,threshold_negative);
            allarm_Roc=[allarm_Roc;i+1];
            allarm_rocCopy=allarm_Roc;

        end
        
    end
    fprintf('Operazione Completata')

    
else
    disp('Operazione Annullata');
end
fprintf('\n Trovati Numero= %d Allarmi RoC (Rate of Change)\n',length(allarm_Roc));




        







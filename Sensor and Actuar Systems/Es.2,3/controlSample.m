%% 1.Input Avvio
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi avviare la verifica del campionamento?(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')

%% 2. Calcolo Passo di campionamneto
    
    deltaTime=diff(time);  % durationArray (N-1)
    deltaVar1=diff(var1);  % diff tra un valore e il precedente
    passo_atteso_sec=mode(seconds(deltaTime(~isnan(seconds(deltaTime))& seconds(deltaTime)>0)));  % utilizzato mediana del delta
    passo_atteso=seconds(passo_atteso_sec); % conversione in duration
    control=true;
    resultNan=0;
    resultNaT=0;
    Passo_confermato=0;
    costanteCampionamento=false;
    fprintf('passo di campionamento atteso : %s\n',char(passo_atteso));
    disp('Inizio scorrimento di verfica.....');
    for i=1:length(time)
        if isnan(var1(i))
            fprintf(' **NOTIFICA**  (NaN) in Var1** a riga %d ,Data:%s.(Gestione di Not a Number(NaN) in var1)\n',i,string(time(i)));
            resultNan=sum(i(:));
          
        end
        if isnat(time(i))
            fprintf(' ** NOTIFICA **(NaT) in time a riga %d.(Gestione di NaT- Not a Time-)\n',i);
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
                fprintf('++++ NOTIFICA++++ Campionamento Non Costante** a riga %d.\n',i);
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
     
        while control
            % fprintf('Scorrimento:Riga %d | Time: %s | var1: %.4f\n',i,datetime(time(i)),var1(i));
            question2=input('Vuoi avviare la verifica del campionamento  (scorrendo tutte le date)?(S/N): ','s');
            fprintf('--------------------------------------------------------------\n');
            if strcmpi(question2,'S')
                 for i=1:length(time)
                     if isnan(var1(i)) 
                         fprintf(' **Notifiica  (NaN) in Var1** a riga %d ,Data:%s.(Gestione di Not a Number(NaN) in var1)\n',i,string(time(i)));
                     end
                     if isnat(time(i))
                         fprintf(' ** Notifica (NaT) in time a riga %d.(Gestione di NaT- Not a Time-)\n',i);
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
                         end
                     end
                     fprintf('Scorrimento:Riga %d | Time: %s | var1: %.4f\n',i,datetime(time(i)),var1(i));
                    control=false;
                    
                 end
                 disp('OPERAZIONE CONCLUSA');
            else
                disp('OPERAZIONE CONCLUSA');
                return;
            
            end
        end
    

else
    disp('Operazione Annullata');
end

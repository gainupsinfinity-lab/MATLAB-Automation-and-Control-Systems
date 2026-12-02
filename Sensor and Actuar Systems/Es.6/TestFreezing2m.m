%% 1. CALCOLO DIFF ISTANTE DI CAMPIONAMENTO
DeltaTime=diff(time);
DeltaVar1=diff(var1);

%% 2. Inserimento Limite e Logica Alarm
limiteFreezing=input('Inserisci il limite minimo di Variazione = ');
for i=1:length(DeltaVar1)
    var_prec=var1(i);
    var_curr=var1(i+1); % istante sucessivo
    delta=DeltaVar1(i);
    data_ora=time(i+1);
    try
        if isnan(delta)
            error('NaT (Not a Number): Impossibile Valutare l" Allarme.');
        end
        if isnat(data_ora)
            error('NaT (Not a Time): Impossibile Valutare l" Allarme.')
        end
    catch ME
        fprintf('[TRY-CATCH]:Errore gestito a riga %d: %s\n',i+1,ME.message);
        continue;
    end

    if abs(delta) <=limiteFreezing     %% dliminato i+i che confonde
        fprintf('++NOTIFICA FREEZING++ data: %s.\n',string(data_ora)); % non ho utilizzato var_curr
        fprintf('Variazione:%.5f | Limite Freezing: %.5f (valore costante rilevato)\n',delta,limiteFreezing);
    end
    if var_prec~=0
        percent_change=(delta/var_prec) * 100;  % Calcolo della variazione %

        if abs(abs(percent_change) -0.01)< 0.0001 % tolleranza se la variazione è solo dello 0.01%
            fprintf('- NOT- VARIAZIONE MINIMA data:  %s\n', string(data_ora));
            fprintf('Variazione Percentuale: %.4f%% (VARIAZIONE MINIMA 0.0001) \n',percent_change);
        end
    end
    
end


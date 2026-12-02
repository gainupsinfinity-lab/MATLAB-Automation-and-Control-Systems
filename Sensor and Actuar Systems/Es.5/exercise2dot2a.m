
fprintf('\n----ROC----\n')
fprintf('\n-----------------------------------------------------------\n');
question=input('Vuoi verificare se esistono violazioni al superamaneto del limite variazione velocita ? "(S/N): ','s');
fprintf('--------------------------------------------------------------\n');
if strcmpi(question,'S')

    while true
        try
            threshold_pos=input('Inserisci Soglia Positiva= ');
            threshold_neg=input('inserisci Soglia Negativa= ');
            if threshold_neg >=0 || threshold_pos <=0
                disp('Attenzione: Soglia Positiva deve essere > 0, Soglia Negativa deve essere <0');
                continue;
            end
            break
        catch ME
            disp(['Errore di input:',ME.message]);
        end
    end
    Roc=diff(var1);
    disp('');
    disp('-------Allarme Velocita di Variazione (Rate of Change------');
    beyond_positive=find(Roc > threshold_pos);
    beyond_negative=find(Roc < threshold_neg);
    if isempty(beyond_positive) && isempty(beyond_negative)
        disp('[OK]: Nessuna violazione su controllo Rate of Change');
    else
        disp('****** ALLARME: VIOLAZIONE LIMITE DI VELOCITA'' RILEVATA******');
        if ~isempty(beyond_positive)
            disp('-----VELOCITA" POSITIVA ECCEDUTA-----');
            fprintf('Soglia Positiva impostata: %.4f\n',threshold_pos);
            for k= 1:length(beyond_positive)
                idx=beyond_positive(k);
                fprintf(' > Variazione tra %s e %s: RoC= +%.4f\n',string(time(idx)),string(time(idx+1)),Roc(idx));
            end
        end
        if ~isempty('beyond_negative')
            disp('-----VELOCITA" NEGATIVA ECCEDUTA-----');
            fprintf('Soglia Negativa impostata: %.4f\n', threshold_neg);
            for k= 1:length(beyond_negative)
                idx=beyond_negative(k);
                fprintf(' > Variazione tra %s e %s: RoC= %.4f\n',string(time(idx)),string(time(idx+1)),Roc(idx));
            end
        end
    end
    fprintf('Operazione Completata')
else
    disp('Operazione Annullata');
end

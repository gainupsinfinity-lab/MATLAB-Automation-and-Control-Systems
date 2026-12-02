%% 1.Creazione Plot di Visualizzazione Tra 2 Istanti di campionamento consecutivi

fprintf('VERIFICA DAL GRAFICO IL VALORE MINIMO DI VARIAZIONE CHE VUOI SCEGLIERE PER ALLARM FREEZING\n\n');
figure('Name','Grafico Completo date/Values');
plot(time,var1);
xlabel('TIME °C','FontSize',12,FontWeight='bold');
ylabel('Temperature','FontSize',12,FontWeight='bold');
grid on;
deltaTime=diff(time);
deltaVar1=diff(var1);
timediff=deltaTime;
t=1:length(deltaVar1);
figure('Name','DeltaVar')
plot(t,deltaVar1);
ylabel('DELTA','FontSize',12,FontWeight='bold');
xlabel('Index File','FontSize',12,FontWeight='bold');
title('Variazione di Temperatura tra gli Istanti di campionamento consecutivi')
grid on;
questionContinue=input('HAI VISUALIZZATO I GRAFICI A DISPOSIZIONE PER VALUTARE ALLARME FREEZING DA INSERIRE?,(S/N) : ','s');
if strcmpi(questionContinue,'S')
    fprintf('\n--INSERIMENTO LIMITE MINIMO DI VARIAZIONE PER ALLARME FREEZING\n');
else
    disp('ANALIZZA E QUANDO SEI PRONTO INSERISCI IL LIMITE DESIDERATO');
    return;
end
%% 2.Verifica Passo di Campionamento e Gestione Nat /Nan
fprintf('\n--------------------------------------------------------------\n');
question=input('Vuoi procedere ? (S/N): ','s');
fprintf('-----------------------------------------------------------------\n');
if strcmpi(question,'S')
    walk_minutes=minutes(1);
    if all(deltaTime==walk_minutes)
        disp('- Passo di campionamento rilevato ** Costante a 1 minuto **');
    else
        disp('\n ATTENZIONE: Passo di campionamento non costante o con valori Nat/Nan\n');
    end
 %% 3. Acqusizione Valore Limite e Logica di sforamento limite in valore assoluto
    ask_limit_freezing=input('\nInserici il limite minimo di variazione (Allarme Freezing, es. 0.0001): ','s');
    limit_freezing=str2double(ask_limit_freezing);
    variazione_assoluta=abs(diff(var1));
    violazione_freezing=find(variazione_assoluta <=limit_freezing);
    if isempty(violazione_freezing)
        disp('[OK]: Nessun evento di Freezing rilevato!');
    else
        disp('[***ALLARM FREEZING RILEVATO:IL VALORE NON VARIA SUFFICIENTEMENTE!***]\n');
        fprintf('SOGLIA IMPOSTATA= %.4f\n',limit_freezing);
        for k=1:length(violazione_freezing)
            idx=violazione_freezing(k);
            VariazioneRilevata=variazione_assoluta(idx);
            fprintf('> Freezing tra %s e %s :Variazione Assoluta =%.6f,(Riga %d:)\n',string(time(idx)),string(time(idx+1)),variazione_assoluta(idx),idx);
        end
          fprintf('TROVATI %d VIOLAZIONI RISPETTO ALLA SOGLIA IMPOSTATA\n', (k));
        
    end
    fprintf('-----------OPERAZIONE COMPLETATA-------------\n');
   
    
    
else
    disp('Operazione Annullata');
end


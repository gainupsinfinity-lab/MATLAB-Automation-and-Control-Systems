%% replica algoritmo Rules Based ipotizzando per semplicità n° 10 immagini in acqusizione

%Gesti Statici
%% 1.a) Inziliazzazione 3 Prametri che saranno quelli del Feature Vectore
featureVector=NaN(3,1);
disp('***Avvio Algoritmo Classificazione Gesto***');
function exit_Rule_Based(messaggio,featureVector)
disp('');
disp('--------------------------------------');
disp(['RISULTATO:',upper(messaggio),'.']);
if ~any(isnan(featureVector))
    disp('FEATURE VECTOR [Area ;Compactness;Protusion Ratio]:');
    disp(featureVector);
end
disp('----------------------------------------');
end
%% 2. Funzione di Conferma 
function value_ok = askConfirm(value,name)  
    fprintf('Hai insertito %s =%6f.\n',name,value);
    while true 
        confirm=input('Il valore inserito e" corretto? (s/n):','s');
        if strcmpi(confirm,'s')
            value_ok= true;
            return;
        elseif strcmpi(confirm,'n')
            value_ok=false;
            return;
        else
            disp('Risposta non valida.Inserisci "s" per si" o "n"per no.');
        end
    end
end
%% 3 Inserimento Valori Area per determinare se l'immagine e' vuota o no

Valori_A_validi=[]; % Valori di area che andranno inseriti se area > 0.1

disp('');
disp('--FASE 1: Inserimento 10 valori delle immagini dell" area--');
while true
    for i=1:3
        while true
            prompt=['inserisci il  ', num2str(i),' valore AREA del parametro A = '];       
           
            A_i=input(prompt);     
           
            if ~isscalar(A_i) || ~isnumeric(A_i) ||  isempty(A_i) 
                disp('Errore: inserisci un singolo numero !');
                continue;
            
            end       
    
            if askConfirm(A_i,'A')%conferma
                break;
            end
        end
        if A_i <0.1
            
            disp('-> IMMAGINE SCARTATA');
            
            continue
        else
            Valori_A_validi=[Valori_A_validi;A_i];
        end
    end
    if isempty(Valori_A_validi)
        exit_Rule_Based('TUTTE LE IMMAGINI SONO VUOTE',featureVector); %EXIT
        disp('operazione completata');
        return
    end

    featureVector(1)=max(Valori_A_validi);
    fprintf('\n %.3f -> e" il valore memorizzato nel Feature Vector, ovvero il parametro con area + grande.\n',featureVector(1));
    %% 3.Inserimento Valori della Compattezza secondo slide;
    fprintf('\n --------------------------------------------------------------------------\n');
    while true
        disp('--- FASE 2:inserimento del parametro B) Compactness');
        prompt=('inserisci il  valore del parametro Compactness nel Feature Vector = ');
        B_i=input(prompt);
        if ~isscalar(B_i) || ~isnumeric(B_i) ||  isempty(B_i) 
            disp('Errore: inserisci un singolo numero !');
            continue;
        end 
        if askConfirm(B_i,'B') %conferma
        break;
        end
    end

    if B_i < 0.25
        featureVector(2)=B_i;
        fprintf('\n---------------------------\n');
        fprintf('TRATTASI DI GESTO: STOP\n')
        disp('Operazione Completata');
        fprintf('Riepilogo Valori Feature Geometriche inserite: \n'); 
        fprintf('Valore Massima Area %.3f: \n',featureVector(1));
        fprintf('Valore Compactness %.3f: \n',featureVector(2));
        return;
    else
        disp('Verifichiamo il tipo di gesto con l" inserimento del paramertro Protusion Ratio' );
        featureVector(2)=B_i;
    end
    disp('--------------------------------------------------------------------------------------')
    %% 4 Inserimento valore Protusion Ratio nel caso la Feature geometrica Compactness sia > 0.25 che segnala altri gesti
    while true
        disp('--- FASE 3:inserimento del parametro C) Protusion Ratio (feature)');
        prompt=('inserisci il  valore del parametro Protusion Ratio nel Feature Vector = ');
        C_i=input(prompt);
        if ~isscalar(C_i) || ~isnumeric(C_i) ||  isempty(C_i) 
            disp('Errore: inserisci un singolo numero !');
            continue;
        end 
        if askConfirm(C_i,'C')%conferma
        break;
        end
    end
    %% 5 Determinazione del Gesto in base al valore inserito del Protusion Ratio
    if C_i > 1.2
        featureVector(3)=C_i;
        fprintf('\n---------------------------\n');
        fprintf('TRATTASI DI GESTO: DESTRA\n');
        disp('Operazione Completata');
        fprintf('Riepilogo Valori Feature Geometriche inserite :\n'); 
        fprintf('Valore Massima Area %.3f: \n',featureVector(1));
        fprintf('Valore Compactness %.3f: \n',featureVector(2));
        fprintf('Valore Protusion Ratio %.3f: \n',featureVector(3));
        return;
    elseif C_i < 1.2
        featureVector(3)=C_i;
        fprintf('\n---------------------------\n');
        fprintf('TRATTASI DI GESTO: SINISTRA\n');
        disp('Operazione Completata');
        fprintf('Riepilogo Valori Feature Geometriche inserite :\n'); 
        fprintf('Valore Massima Area %.3f: \n',featureVector(1));
        fprintf('Valore Compactness %.3f: \n',featureVector(2));
        fprintf('Valore Protusion Ratio %.3f: \n',featureVector(3));
        return;
    else
         featureVector(3)=C_i;
         fprintf('\n---------------------------\n');
         fprintf('LA MANO E" A RISPOSO ');
         disp('Operazione Completata\n');
         fprintf('Riepilogo Valori Feature Geometriche inserite: \n'); 
         fprintf('Valore Massima Area %.3f: \n',featureVector(1));
         fprintf('Valore Compactness %.3f: \n',featureVector(2));
         fprintf('Valore Protusion Ratio %.3f: \n',featureVector(3));
        return;
    end
    
end

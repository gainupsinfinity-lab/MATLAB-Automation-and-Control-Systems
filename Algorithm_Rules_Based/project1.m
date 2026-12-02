%1. replica algoritmo Rules Based con impementazione 3 Paramteri diversi
%Gesti Statici

%% 1 Inziliazzazione 3 Prametri che saranno quelli del Feature Vectore
% start uaguale al file RulseBased.n con inserimento area 

featureVector=NaN(3,1);
disp('***Avvio Algoritmo Classificazione Gesto***');
function exit_Rule_Based(messaggio,featureVector)
disp('');
disp('--------------------------------------');
disp(['RISULTATO:',upper(messaggio),'.']);
if ~any(isnan(featureVector))
    disp('VALORI FEATURE INSERITE NEL CLASSIFICATORE [A;B;C]:');
    disp(featureVector);
end
disp('----------------------------------------');
end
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

Valori_A_validi=[];

disp('');
disp('--FASE 1: Inserimento 10 valori delle immagini dell" area--');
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
    return
end

featureVector(1)=max(Valori_A_validi);
fprintf("\n %.3f memorizzato nel Feature Vector, ovvero il parametro con area + grande.\n",featureVector(1));

%% Inserimento e Selezione parametro B
disp('');
disp('--- FASE 2:inserimento del parametro B (feature)');
disp('Seleziona la Feature Geometrica per il parametro B: ');
disp(' 1) Border Lenght');
disp(' 2) Compactness');
disp(' 3) Orientation');

while true 
    Choice_B= input('inserisci il numero della scelta(1,2,o 3): ');
    if ~isscalar(Choice_B) || ~isnumeric(Choice_B) ||  isempty(Choice_B)|| Choice_B < 1 || Choice_B> 3 || mod(Choice_B,1)~=0 
        disp('Scelta non valida. Inserisci 1,2,o 3');
        continue
    end
    if Choice_B==3
         disp('Ricorda che l"inserimento del parametro (Orientation)ha come unità di misura il grado °');
        disp('Inserire un valore= 30 , significa 30°');
    end
    break
end
% inserimento del Valore di B
while true
    if  Choice_B==1
        name_B='BORDER LENGHT';
    elseif Choice_B ==2
        name_B='Compactness';
    else
        
        name_B='Orientation';
    end
    prompt_B=['Inserisci il valore del parametro (',name_B,') = '];
    B=input(prompt_B);
    if ~isscalar(B) || ~isnumeric(B) ||isempty(B)
        disp('Errore : Inserisci un numero singolo');
        conitnue;
    end
    if askConfirm(B,name_B) %conferma
        featureVector(2)=B;
        break;
    end
end
% Scelta BORDER LENGHT
if Choice_B==1
    if B <=1.405
        exit_Rule_Based('TRATTASI DI GESTO IN POSIZIONE DI RIPOSO',featureVector); %EXIT
        return;
    else
        disp('Inserito nel Feature Vector il Parametro B. Verra" richiesto di inserire il Parametro C (Protusion Ratio): ');
        disp('Attraverso la Protusion Ratio si identifichera" la Posizione del Gesto');
        while true
            C=input('Inserisci il valore per il Parametro C (Protusion Ratio) = ');
            if ~isscalar(C) || ~isnumeric(C) ||isempty(C)
                disp('Errore: inserisci un singolo numero');
                continue
            end
            if askConfirm(C,'C') %conferma
                featureVector(3)= C;
                break
            end
        end
        if C>=1 && C<=1.042
            exit_Rule_Based('TRATTASI GESTO "POSIZIONE DI RIPOSO',featureVector); %EXIT
            return
        elseif C <= 0.61
           exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO SINISTRA"',featureVector); %EXIT
            return;
        elseif C >=1.2
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO DESTRA',featureVector);
            return;
        elseif C > 1.06 && C<=1.17
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI STOP',featureVector);
            return;
        else 
            exit_Rule_Based('VALORI CHE NON PERFORMANO L" INDETIFICAZIONE DEI GESTI',featureVector);
            return
        end
    end
elseif Choice_B==2
    if B< 0.25
        exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI STOP',featureVector);
        return;
    else
        disp('Inserito nel Feature Vector il Parametro B. Verra" richiesto di inserire il Parametro C (Protusion Ratio): ');
        disp('Attraverso la Protusion Ratio si identifichera" la Posizione del Gesto');
        while true
           C=input('Inserisci il valore per il Parametro C (Protusion Ratio) = ');
           if ~isscalar(C) || ~isnumeric(C) ||isempty(C)
                disp('Errore: inserisci un singolo numero');
                continue
           end
           if askConfirm(C,'C')
               featureVector(3)=C;
               break
           end
        end
        if C> 1.2
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO DESTRA',featureVector);
            return;

        elseif C <1.2 && C ~=1
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO SINSITRA',featureVector);
            return;
        elseif C ==1
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI STOP',featureVector);
            return;
        else
            exit_Rule_Based('TRATTASI DI GESTO "MANO FERMA (IDLE)',featureVector);
            return;
        end
    end
elseif Choice_B==3
    if B > 145
        exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO DESTRA',featureVector')
        return;
    else
        disp('Inserito nel Feature Vector il Parametro B. Verra" richiesto di inserire il Parametro C (Protusion Ratio): ');
        disp('Attraverso la Protusion Ratio si identifichera" la Posizione del Gesto');

         while true
           C=input('Inserisci il valore per il Parametro C (Protusion Ratio) = ');
           if ~isscalar(C) || ~isnumeric(C) ||isempty(C)
                disp('Errore: inserisci un singolo numero');
                continue
           end
           if askConfirm(C,'C')
               featureVector(3)=C;
               break
           end
         end
         if C> 1.2
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO DESTRA',featureVector);
            return;

        elseif C <1.2
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI MANO SINSITRA',featureVector);
            return;
        elseif C ==1
            exit_Rule_Based('TRATTASI DI GESTO "POSIZIONE DI STOP',featureVector);
            return;
        else
            exit_Rule_Based('TRATTASI DI GESTO "MANO FERMA',featureVector);
            return;
        end

    end

end



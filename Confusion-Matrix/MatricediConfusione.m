%% 1 Creazione funzione per conferma Input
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
%% 2 Note info e Specifiche classi 
disp('');
disp('-------------------------------------')
disp("1) Creazione Matrice di Confusione");
disp("2) Acquisizione max di n° 100 immagini totali Classificate Per Classe Predetta rilevate dal sistema di Riconoscimento");
disp("3) Calcolo di n°6 Riconoscimento Espressioni facciali :Anger,Disgust,Fear,Happines,'Sadness','Surprise'");
disp("4) Associa ad ogni Classe Reale il totale delle immagini classificate dal sistema di riconoscimento (Classe Predetta)");
disp("5) Inserisci solo valori interi (min:0, max:100) E PREMI INVIO");
disp("6) I valori NaN o  il Premere Invio senza inserimento del valore verrà conteggiato come zero");
disp('-------------------------------------')

ClasseReale={'Anger','Disgust','Fear','Happiness','Sadness','Surprise'};
ClassePredetta ={'Anger','Disgust','Fear','Happiness','Sadness','Surprise'};
N_DIM=length(ClasseReale);
M_DIM=length(ClassePredetta);

%% 3 Creazione Matrice di Confusione
matrice_dati=zeros(N_DIM,M_DIM);
disp('***Inserimento dati Matrice di Confusione***');
disp('');

for i =1:N_DIM
    current_row_sum=0;
    for j=1:M_DIM
        if current_row_sum ==100
            matrice_dati(i,j:M_DIM)=0;
            break;
        end
        remaining_capacity=100-current_row_sum;
        
        while true
            prompt=sprintf("Immettere n°immagini riconosciute per ->  %s/%s(max%d): = ",ClasseReale{i},ClassePredetta{j},remaining_capacity);
        %insert=false;

        %while ~insert
            input_str=input(prompt,"s");
            if isempty(input_str)|| strcmpi(input_str,'nan')
                value=0;
           % if strcmp(input_str,'nan') && strcmp(input_str,'NaN')
               %value=0;
                %insert=true;     
            %elseif strcmp(input_str,'') 
             %   value=0;
              %  insert=true;    
            
            else
                value=str2double(input_str);
            end

                if isnan(value) || value < 0 || value > remaining_capacity || mod(value,1)~=0 
                    disp('ERRORE: input non valido.Il valore deve essere un intero tra 0 e 100');
                    disp('------ Immagini max inserite 100------')
                    continue;

                elseif abs(value-round(value))> 0
                    fprintf('Inserire un numero intero !');
                    continue;
                %else
                 %   insert=true;
                end
                if ~ askConfirm(value,[ClasseReale{i},'/',ClassePredetta{j}])
                    continue;
                end
                matrice_dati(i,j)=value;
                current_row_sum=current_row_sum + value;

                if current_row_sum==100 && j<M_DIM
                    disp('*** Hai Raggiunto il Totale massimo di inserimento(100) per questa classe Reale***');
                end
                break;
        end        
    end
end
disp('');
disp('***INSERIMENTO COMPLETATO****');

%% 4 Visualizzazione Matrice pc
complete_table=array2table(matrice_dati,'RowNames',ClasseReale,'VariableNames',ClassePredetta);
disp('');
disp('--MATRICE DI CONFUSIONE COMPLETATA--');
disp(complete_table);

%% 5 Visualizzazione Matrice come immagine 
figure('Name','Visualizzazione Matrice di Confusione')
subplot(1,1,1);
imagesc(matrice_dati);
%colorbar;
title('Matrice di Confusione - N°Espressioni Facciali Riconosciute');
xlabel('CLASSE PREDETTA','FontSize',20,'FontWeight','bold');
ylabel('CLASSE REALE','FontSize',20,'FontWeight','bold');
set(gca,'XTick',1:length(ClassePredetta),'XTickLabel',ClassePredetta,'XTickLabelRotation',45,'FontSize',13)
set(gca,'YTick',1:length(ClasseReale),'YTickLabel',ClasseReale,'FontSize',13);
colormap('sky');
 % inserimento dati raccolti nella immagine
[rows,cols]=size(matrice_dati);
for r=1:rows
    for c=1:cols
        text(c,r,num2str(matrice_dati(r,c)),'HorizontalAlignment','center','Color','k','FontWeight','bold','FontSize',12);
    end
end

%% 6 CALCOLO TASSO DI RICONOSCIMENTO COMPLESSIVO
DiagValue=sum(diag(matrice_dati));
Total_Element=sum(matrice_dati(:));
TotalRateRecognition= ((DiagValue/Total_Element) *100);
if isnan(TotalRateRecognition)
    TotalRateRecognition=0;
end
disp('--------------------------------------------------')
fprintf('-Tasso di riconoscimento complessivo= %.3f%%%% \n',TotalRateRecognition);
disp('-------------------------------------------------- ');
%% 7 CLACOLO TASSO DI RICONOSCIMENTO PER CLASSE REALE
RecognitionRateC=nan(rows,1);
d=diag(matrice_dati);
for i= 1:rows
    rowSum=sum(matrice_dati(i,:));
    if rowSum== 0
        RecognitionRateC(i)=0;
    else
        if i<=length(d)
            RecognitionRateC(i)=(d(i)/rowSum)*100;
        else
            RecognitionRateC(i)=0;
        end
    end
end
disp('--- TASSO DI RICONOSCIMENTO PER CLASSE REALE---')
for i=1:rows
    
    fprintf('Tasso Riconoscimento per CLASSE REALE %s=%.2f%%\n',ClasseReale{i},RecognitionRateC(i));
    
end
disp('------------------------------------------------');

%% 8 IMMAGINE A TORTA RELATIVO AL TASSO DI RICONOSCIMENTO COMPLESSIVO

figure('Name','Tasso di Riconoscimento complessivo','NumberTitle','off')
subplot(2,2,1);
TotRecognition=TotalRateRecognition/100;
y_data=[TotRecognition,1-TotRecognition];
pie(y_data,{'Tasso Riconoscimento %',' Non Riconosciuti %'});
title(sprintf('Tasso di Riconoscimento Complessivo: %.2f%% \n',TotalRateRecognition));
grid on
subplot(2,2,2);
NoExpression=100-TotalRateRecognition;
TotNonRecognition=(100-TotalRateRecognition)/100;
y_datatwo=[TotNonRecognition,1-TotNonRecognition];
pie(y_datatwo,{'Non Riconosciuti %','Tasso Riconoscimento %'});
title(sprintf('Tasso di non Riconoscimento Complessivo: %.2f%% \n',NoExpression));

%% 9 Totale Immagini Riconosciute istogramma
subplot(2,2,3);
bar(RecognitionRateC,'green');
title('Tasso riconoscimento per CLASSE REALE');
xticks(1:N_DIM);
xticklabels(ClasseReale);
ylabel('Tasso di riconoscimento (%)','FontSize',10,'FontWeight','bold');
ylim([0 100])
grid on
%% 10 Totale Immagini Riconosciute Grafico Lineare
subplot(2,2,4)
plot(RecognitionRateC,'b-o','LineWidth',2,'Color','green');
title('Grafico Tasso riconoscimento per CLASSE REALE');
xticks(1:N_DIM);
xticklabels(ClasseReale);
ylabel('Tasso di riconoscimento (%)','FontSize',10,'FontWeight','bold');
ylim([0 100]);
grid on

%% 11 Totale Immagini Riconosciute VS. Totale Immagini NoN riconosciute per Classe
figure('Name','Totale Immagini Riconosciute VS. Totale Immagini NoN riconosciute per Classe','NumberTitle','off');
subplot(2,1,1);
diag_=diag(matrice_dati);
bar(diag_,'green');
set(gca,'Xtick',1:length(ClasseReale),'XtickLabel',ClasseReale,'FontWeight','bold');
ylabel('N°Espressioni Facciali Riconosciute','FontSize',10,'FontWeight','bold');
xlabel(' N° CLASSE REALE','FontSize',7,'FontWeight','bold');
ylim([0 100]);
grid on

subplot(2,1,2);
sum_rows=sum(matrice_dati,2);
bar(sum_rows-diag_,'red');
set(gca,'Xtick',1:length(ClasseReale),'XtickLabel',ClasseReale,'FontWeight','bold');
ylim([0 100])
ylabel('N° Espressioni Non Riconosciute','FontSize',10,'FontWeight','bold');
%xlabel('Epressioni Facciali per CLASSE REALE','FontSize',10,'FontWeight','bold');
grid on

%% 12 Calcolo Deviazione Standard fuori dalla Diagonale
disp('');
disp('Devizione Standard');
deviazioneStandard_ClasseReale=nan(N_DIM,1);
for i=1:N_DIM
    perClasseReale=matrice_dati(i,:);
    indexOutDiag=(1:M_DIM)~=i;
    valori_confusione=perClasseReale(indexOutDiag);
    if length(valori_confusione)>1
        deviazioneStandard_ClasseReale(i)=std(valori_confusione);
    else
        deviazioneStandard_ClasseReale(i)=0;
    end
    fprintf('Dev.Std per Classe Reale %s=%.3f\n',ClasseReale{i},deviazioneStandard_ClasseReale(i));
end
disp('--------------------------------------------------------');












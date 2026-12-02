% 1. Creazione matrice 10x10 random

IMG_DIM=10;    %immagine dimensione
StrElem_DIM=3; % Structuring Element
Color.Black=0; % associazione Binaria colori
Color.White=1;
%creazione matrice Random
rng default
Matrix_10x10 = randi([Color.Black,Color.White],IMG_DIM,IMG_DIM);
disp('------------------------------------');
disp(['1.Matrice input',num2str(IMG_DIM),'x',num2str(IMG_DIM),'Casuale(0=Black,1=White):']);
disp(Matrix_10x10);

%% 2. Inizializzazione e Algoritmo di Scorrimento Struttrale

% inizializzazione bin Istogramma
Total_White = 0;
Total_Black = 0;

%Delimitazione scorrimento Structuring Element
% (MaxPos identifica la massima posizione) 
Max_Pos=IMG_DIM-StrElem_DIM+1; % 10-3+1=8

disp(['2.Avvio rilevamento Structuring Element che scorrerà da (1,1) a (',num2str(Max_Pos),',', num2str(Max_Pos),').']);
% Traslazione/scorrimento riga x riga da 1 a 8
for row=1:Max_Pos
    %Traslazione/scorrimento colonna x colonna (da 1 a 8)
    for column=1:Max_Pos
        % 2.1. Estrazione 3x3 su 10x10
        row_end=row + StrElem_DIM-1;
        column_end=column +StrElem_DIM -1;
        format compact
        matrix_3x3=Matrix_10x10(row:row_end,column:column_end);

        % 2.2. Rilvamento dei colori
        
        % rilevamento se è presente un Bianco
        detect_white=any(matrix_3x3(:)==Color.White);

        %rilevamento se è presente un Nero(valore 1)
        detect_Black=any(matrix_3x3(:)==Color.Black);

        % 2.3. Aggiornamento ed incremento di +1 B/N
        if detect_white
            Total_White=Total_White +1;
        end
        if detect_Black
            Total_Black=Total_Black +1;
        end
    end
    fprintf('Riga %d completata: Totale: Bianchi=%d, Neri=%d\n',row,Total_White,Total_Black);
end

%% 3 Visualizzazione Risultati
%calcolo totale posizioni in cui Structuring Element è stato posizionato
Total_Number_Position=Max_Pos*Max_Pos; % 8 *8 =64
disp('');
disp('------------------------------------');
disp('RISULTATO FINALE DEL RILEVAMENTO STRUTTURALE:');
fprintf('Numero Totale di Posizioni Scansionate da Structuring Element: %d\n',Total_Number_Position);
fprintf('Totale Bin Bianchi incrementato: %d\n',Total_White);
fprintf('Totale Bin Neri incrementato: %d\n',Total_Black);
disp('------------------------------------');

% Grafico dei Risultati
figure('Name','Acqusizione Immagine e utilizzo del CSD')
subplot(1,2,1)
imshow(Matrix_10x10,'InitialMagnification','fit');
%colormap(gray);
title(['Immagine',num2str(IMG_DIM),'x',num2str(IMG_DIM),' pixel']);

subplot(1,2,2)

Istogramma_Bin = [Total_Black,Total_White];
bar_labels= {'BLACK','WHITE'};
bar_Colors=[0 0 0;1 1 1];
hbar=bar(Istogramma_Bin);
hbar.FaceColor='flat';
hbar.CData=bar_Colors;
set(gca,'XTickLabel',bar_labels,'FontSize',16,'FontWeight','bold');
title_String=sprintf('Structuring Element: Black=%d, White=%d',Total_Black,Total_White);
%title(['Structuring Element: Black =' num2str(Total_Black),' White=',num2str(Total_White)]);
ylabel('Conteggio rilevamento',FontSize=16,FontWeight='bold');
title(title_String)

grid on 

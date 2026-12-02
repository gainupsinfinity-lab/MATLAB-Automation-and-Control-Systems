disp('Esercizio 1 progetto n° 5');
disp('');
%definzione input utente per intervallo di tempo
disp('Date del file dal  31-Dec-2023 23:00:00 al 03-Jan-2024 01:00:00');
disp('Inserimento Data Temporale -> (esempio formato: 31-Dec-2023 23:00:00 )');

dateInit_str=input('Inserisci la data inziale in formato dd-MMM-uuuu HH:mm:ss: ','s');
dateFinaly_str=input('Inserisci la data finale in formato dd-MMM-uuuu HH:mm:ss: ','s');
% conversione in formato dateTime e gestione errori
try
    t_start=datetime(dateInit_str,'InputFormat','dd-MMM-uuuu HH:mm:ss');
    t_end=datetime(dateFinaly_str,InputFormat="dd-MMM-uuuu HH:mm:ss");
catch
    disp('Errore:Formato data/ora non valido.Assicurati di usare il formato dd-MMM-uuuu HH:mm:ss ');
    return;
end

%verifica e conferma dell'intervallo 
if t_start<time(1) || t_end >time(end)
    disp('Errore: L" intervallo scelto non e" compreso tra quelli presenti');
    return;
elseif t_start >t_end 
    disp('Errata scelta di data temporale');
      return;
end
confirm=input('Confermi la data inziale e Finale? (s/n):','s');
if ~strcmpi(confirm,'S')
    disp('Operazione annullata');
    return;
end
% DEFINIZIONE COLONNE
fprintf('\nSeleziona le colonne che vuoi visualizzare:\n');
fprintf(' 1: Tutte le colonne\n');
fprintf(' 2: Solo la prima colonna\n');
fprintf(' 3: Solo la seconda colonna\n');
fprintf(' 4: Solo la terza colonna\n');
choice_col=input('Inserisci il numero della tua scelta: ');
if ~ismember(choice_col,1:4)
    disp('Errore: Scelta colonna non valida. Operazione annullata.');
    return;
end

% filter date
idx=isbetween(time,t_start,t_end);
TimeFilter=time(idx);
matr1Filter=matr1(idx,:);


%plot
figure('Name','Visualizzazione Temperatura °C \ TimeStamp');
hold on
xlabel('Interval of Time','FontSize',14,'FontWeight','bold','Color','k');
ylabel('Temperature °C','FontSize',14,'FontWeight','bold','Color','k');
grid on;
switch choice_col
    case 1
        for i=1:length(matr1Filter(:,1))
            nperiod1=TimeFilter(i);
           % disp(matr1Filter(:,1));
            fprintf('\n%s : %.3f%°C',nperiod1(:,1),matr1Filter(i));
            fprintf('°C -> I Column');
        end
        for m=1:length(matr1Filter(:,2))
            nperiod2=TimeFilter(m);
          % disp(matr1Filter(:,2));
            fprintf('\n%s : %.3f%°C',nperiod2(1:end),matr1Filter(m,2));
            fprintf('°C -> II Column');
        end
        for k=1:length(matr1Filter(:,3))
            nperiod3=TimeFilter(k);
          % disp(matr1Filter(:,3));
            fprintf('\n%s : %.3f%°C',nperiod3(1:end),matr1Filter(k,3));
            fprintf('°C -> III Column');
        end
        
        if  t_start ==t_end
            fprintf('\n\n');
            disp('Grafico Non disponibile per una sola data temporale');
           
            return;
        else
       
            plot(TimeFilter,matr1Filter(:,1),'r-','DisplayName','Column 1)','MarkerSize',10);
            plot(TimeFilter,matr1Filter(:,2),'g-','DisplayName','Column 2)','MarkerSize',10);
            plot(TimeFilter,matr1Filter(:,3),'b-','DisplayName','Column 3)',MarkerSize=10);
            legendCol={'Column 1','Column 2','Column 3'};
            titleGraphic='All 3 Columns';
        end
    case 2
        for i=1:length(matr1Filter(:,1))
            nperiod1=TimeFilter(i);
           
            fprintf('\n%s : %.3f%°C',nperiod1(:,1),matr1Filter(i));
            fprintf('°C -> I column');
        end
         if  t_start ==t_end
            fprintf('\n\n');
            disp(' Grafico Non disponibile per una sola data temporale');
           
            return;
         else
             plot(TimeFilter,matr1Filter(:,1),'r-','DisplayName','Column 1)');
             legendCol={'Column 1'};
             titleGraphic='Only Column 1';
         end
    case 3
         for m=1:length(matr1Filter(:,2))
            nperiod2=TimeFilter(m);
          % disp(matr1Filter(:,2));
            fprintf('\n%s : %.3f%°C',nperiod2(1:end),matr1Filter(m,2));
            fprintf('°C -> II Column');
        end
         if  t_start ==t_end
            fprintf('\n\n');
            disp(' Grafico Non disponibile per una sola data temporale');
           
            return;
         else
             plot(TimeFilter,matr1Filter(:,2),'g-','DisplayName','Column 2)');
             legendCol={'Column 2'};
             titleGraphic='Only Column 2';
         end
    case 4
         for k=1:length(matr1Filter(:,3))
            nperiod3=TimeFilter(k);
          % disp(matr1Filter(:,3));
            fprintf('\n%s : %.3f%°C',nperiod3(1:end),matr1Filter(k,3));
            fprintf('°C -> III Column');
         end
          if  t_start ==t_end
            fprintf('\n\n');
            disp(' Grafico Non disponibile per una sola data temporale');
           
            return;
          else
              plot(TimeFilter,matr1Filter(:,3),'b-','DisplayName','Column 3)');
             legendCol={'Colonna 3'};
             titleGraphic='Only Column 3';
         end


        
end
legend(legendCol,'Location','best');
subtitle(titleGraphic);
hold off;

fprintf('\nVisualizzazione completata per l"intervallo selezionato e le colonne scelte.\n');
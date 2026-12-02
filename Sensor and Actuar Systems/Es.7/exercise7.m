% CALCOLO TEMPERATURA MEDIA ORARIA
%% 1. Gestione Nat/NaN
try
    idx_nat=isnat(time);   %rimozione righe su timetable
    if any(idx_nat)
        fprintf('Rilevati %d valori NaT- Not a Time. Queste righe sono escluse dal calcolo\.',sum(idx_nat));
        Time_clean=time(~idx_nat);
        Var1_clean=var1(~idx_nat);
    else
        Time_clean=time;
        Var1_clean=var1;
    end
%% 2. Creazione TimeTable
    % gestione dati temporali

    TTable=timetable(Time_clean,Var1_clean);
    TT_hourly=retime(TTable,'hourly','mean'); %raggruppamento per ogni ora a partire dallo scoccare

%% 3. Estrazione risultati da Riche NaN

    MeanHours=TT_hourly.Var1_clean;
    TimeHours=TT_hourly.Time_clean;

    idx_nan_mean=isnan(MeanHours);

    MeanHours=MeanHours(~idx_nan_mean);
    TimeHours= TimeHours(~idx_nan_mean);
    fprintf('Media Oraria calcolata per %d intervalli orari,gestendo Nan/NaT.\n',length(MeanHours));
catch ME
    disp(' ERRORE GRAVE nel calcolo della media oraria');
    disp(['Dettaglio errore:',ME.message])
    return;
end
%% 4.Calcolo Media Oraria
DeltaMediaOraria=[0;diff(MeanHours)];
%% 5.Visualizzazione Dati
fprintf('\n\n-----RIEPILOGO DETTAGLIO MEDIA ORARIA----\n');
dispTable=table(TimeHours,MeanHours,DeltaMediaOraria);
disp(dispTable);

fprintf('---------OPERAZIONE COMPLETATA--------\n');
disp('Fine');
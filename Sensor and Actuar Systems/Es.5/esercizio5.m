fprintf('\n----CALCOLO MASSIMO E MINIMO TRA 2 ISTANTI DI TEMPO CONSECUTIVI (DELTA VAR1 File Mat3)----\n')
deltaVar1=diff(var1);
timeDelta=time(2:end);

deltaVar1_valid=deltaVar1(~isnan(deltaVar1));
timeDelta_valid=timeDelta(~isnan(deltaVar1));


[max_delta,idx_max_delta]=max(deltaVar1_valid);
dt_max_delta=timeDelta_valid(idx_max_delta);
fprintf('\n Valore Massimo della variazione (Max deltaVar1):\n');
fprintf('- Valore:%.4f | Data temporale associata:%s\n',max_delta,string(dt_max_delta));

[min_delta,idx_min_delta]=min(deltaVar1_valid);
dt_min_delta=timeDelta_valid(idx_min_delta);
fprintf('\n Valore Minimo della variazione (Min deltaVar1):\n');
fprintf('- Valore:%.4f | Data temporale associata:%s\n\n',min_delta,string(dt_min_delta));
if isnat(dt_min_delta)||isnat(dt_max_delta)
    fprintf('[NOTIFICA]: il min/max Delta e" associato ad un instante temporale **NaT**.\n');
    disp('---(la data associata e" il time(t) che ha causato la variazione Var1(t)-Var1(t-1)---\n\n');
end


fprintf('------------OPERAZIONE COMPLETATA-----------------\n');



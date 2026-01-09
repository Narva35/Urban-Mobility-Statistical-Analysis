pkg load statistics
pkg load io
[A,B,C]=xlsread('GrupoG01_amostra.xlsx');
whos
observ=A(7:109,1); %importa as observações
observ;
idade = A(7:109,13);
mean(idade);
std(idade);
%Boxplot idade
idade = A(7:109,13);
figure(1)
boxplot(idade)
axis([0,2]);
set(gca (),'xtick',[1],'xticklabel','Indíviduos em estudo');
title('Boxplot: Idade dos individuos');

%histograma numero de viagens por meio de transporte
meio_transporte=B(8:110,12);
meio_autocarro = sum(strcmp(meio_transporte,'Autocarro'));
meio_comboio = sum(strcmp(meio_transporte,'Comboio'));
meio_metro = sum(strcmp(meio_transporte,'Metro'));
meio_automovel = sum(strcmp(meio_transporte,'Automóvel'));
meio_TVDE = sum(strcmp(meio_transporte,'TVDE'));
meio_pe = sum(strcmp(meio_transporte,'Pé'));
meio_trotinete = sum(strcmp(meio_transporte,'Trotinete'));
dados = [meio_autocarro,meio_automovel,meio_comboio,meio_metro,meio_pe,meio_TVDE, meio_trotinete];
figure(2)
bar(dados)
axis([0,8]);
title('Número de viagens por meio de transporte')
set(gca,'xticklabel', {'Autocarro','Automóvel','Comboio','Metro','Pé','TVDE','Trotinete'});
set(gca,'xlabel','MEIOS DE TRANSPORTE','ylabel','NÚMERO DE VIAGENS');

%Boxplot distância percorrida vs tipos de viangens
distancia_percorrida=A(7:109,11);
tipo_de_viagem=B(8:110,4);
distancia_lazer = distancia_percorrida(strcmp(tipo_de_viagem,'Lazer'));
distancia_profissional = distancia_percorrida(strcmp(tipo_de_viagem,'Profissional'));
figure(3)
axis([0,3]);
boxplot({distancia_lazer, distancia_profissional});
set(gca (),'xtick',[1 2],'xticklabel',{'Lazer', 'Profissional'}, 'ylabel','km');
title('Distância percorrida vs Tipo de viagem');

%boxplot idade por meio de transporte
idade = A(7:109,13);
idade_autocarro = idade(strcmp(meio_transporte,'Autocarro'));
idade_pe = idade(strcmp(meio_transporte,'Pé'));
idade_automovel = idade(strcmp(meio_transporte,'Automóvel'));
idade_metro = idade(strcmp(meio_transporte,'Metro'));
figure(4)
axis([0,5]);
boxplot({idade_autocarro, idade_automovel, idade_metro, idade_pe});
set(gca (),'xtick',[1 2 3 4],'xticklabel',{'Autocarro', 'Automóvel','Metro','Pé'});
title('Idade vs Meio de transporte');

%Diagrama de dispersão
concelho_partida=B(8:110,7);
concelho_chegada=B(8:110,8);
nump_pacos=sum(strcmp(concelho_partida,'Paços de Ferreira'));
nump_gaia=sum(strcmp(concelho_partida,'Vila Nova de Gaia'));
nump_porto=sum(strcmp(concelho_partida,'Porto'));
nump_guima=sum(strcmp(concelho_partida,'Guimarães'));
nump_paiva=sum(strcmp(concelho_partida,'Castelo de Paiva'));
nump_maia=sum(strcmp(concelho_partida,'Maia'));
nump_valongo=sum(strcmp(concelho_partida,'Valongo '));
nump_penafiel=sum(strcmp(concelho_partida,'Penafiel'));
nump_aveiro=sum(strcmp(concelho_partida,'Aveiro'));
nump_cinfaes=sum(strcmp(concelho_partida,'Cinfães'));
nump_matosinhos=sum(strcmp(concelho_partida,'Matosinhos'));
nump_braga=sum(strcmp(concelho_partida,'Braga'));
nump_varzim=sum(strcmp(concelho_partida,'Póvoa de Varzim'));
nump_gondomar=sum(strcmp(concelho_partida,'Gondomar'));
valores_x=[nump_pacos,nump_gaia,nump_porto,nump_guima,nump_paiva,nump_maia,nump_valongo,nump_penafiel,nump_aveiro,nump_cinfaes,nump_matosinhos,nump_braga,nump_varzim,nump_gondomar];
numc_pacos=sum(strcmp(concelho_chegada,'Paços de Ferreira'));
numc_gaia=sum(strcmp(concelho_chegada,'Vila Nova de Gaia'));
numc_porto=sum(strcmp(concelho_chegada,'Porto'));
numc_guima=sum(strcmp(concelho_chegada,'Guimarães'));
numc_paiva=sum(strcmp(concelho_chegada,'Castelo de Paiva'));
numc_maia=sum(strcmp(concelho_chegada,'Maia'));
numc_valongo=sum(strcmp(concelho_chegada,'Valongo '));
numc_penafiel=sum(strcmp(concelho_chegada,'Penafiel'));
numc_aveiro=sum(strcmp(concelho_chegada,'Aveiro'));
numc_cinfaes=sum(strcmp(concelho_chegada,'Cinfães'));
numc_matosinhos=sum(strcmp(concelho_chegada,'Matosinhos'));
numc_santo=sum(strcmp(concelho_chegada,'Santo Tirso'));
numc_vc=sum(strcmp(concelho_chegada,'Vila do Conde'));
numc_canedo=sum(strcmp(concelho_chegada,'Canedo'));
numc_marco=sum(strcmp(concelho_chegada,'Marco de Canavezes'));
numc_paredes=sum(strcmp(concelho_chegada,'Paredes'));
numc_fafe=sum(strcmp(concelho_chegada,'Fafe'));
numc_famalicao=sum(strcmp(concelho_chegada,'Vila Nova de Famalicão'));
numc_oliveira=sum(strcmp(concelho_chegada,'Oliveira de Azeméis'));
valores_y=[numc_pacos,numc_gaia,numc_porto,numc_guima,numc_paiva,numc_maia,numc_valongo,numc_penafiel,numc_aveiro,numc_cinfaes,numc_matosinhos,numc_santo,numc_vc,numc_canedo,numc_marco,numc_paredes,numc_fafe,numc_famalicao,numc_oliveira];
figure(5);
%plot(valores_x,valores_y,'o');
title('Fluxo de Mobilidade entre Concelhos');
xlabel('Concelho de Partida');
ylabel('Concelho de Chegada');
set(gca, 'xtick',[1 2 3 4 5 6 7 8 9 10 11 12 13 14],'xticklabel', {'PF','VG','P','G','CP','M','V','Pe','A','C','Mat','B','PV','G'});
set(gca, 'ytick',[1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19],'yticklabel',{'PF','VG','P','G','CP','M','Val','Pen','A','C','Mat','ST','VC','MC','Par','F','Fama','OA','Can'});

%horas
hora_inicio = A(7:109,9);
horas_i_formatadas = datestr(hora_inicio, 'HH:MM');
hora_final = A(7:109,10);
horas_f_formatadas = datestr(hora_final,'HH:MM');
diferenca_horas_formatadas = datestr(hora_final-hora_inicio, 'HH:MM');
diferenca_horas = hora_final-hora_inicio;
diferenca_horas(diferenca_horas < 0) = diferenca_horas(diferenca_horas < 0) + 1; %para passar tudo a positivo
distancia_percorrida=A(7:109,11);

%gráfico distância vs tempo
horas_corretas = [0,0.02,0.04,0.06,0.08,0.1];
figure(5)
plot(distancia_percorrida, diferenca_horas,'o');
title('Gráfico distância vs tempo');
xlabel('Distância em km');
ylabel('Tempo de viagem (HH:MM)');
horas_forma_corretas = datestr(horas_corretas,'HH:MM');
set(gca(),'yticklabel',horas_forma_corretas,'fontsize',14);

%gráfico distância tempo de automóvel
horas_corretas = [0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08];
horas_forma_corretas = datestr(horas_corretas,'HH:MM');
automovel = strcmp(meio_transporte,'Automóvel');
distancia_automovel = distancia_percorrida(automovel);
tempo_automovel = diferenca_horas(automovel);
figure(6)
plot(distancia_automovel,tempo_automovel,'o');
title('Relação do tempo com a distância de uma viagem de automóvel');
xlabel('Distância em km');
ylabel('Tempo de viagem (HH:MM)');
set(gca(),'yticklabel',horas_forma_corretas,'fontsize',10);

%gráfico distancia tempo de autocarro
horas_corretas = [0,0.02,0.04,0.06,0.08,0.1];
horas_forma_corretas = datestr(horas_corretas,'HH:MM');
autocarro = strcmp(meio_transporte,'Autocarro');
distancia_autocarro = distancia_percorrida(autocarro);
tempo_autocarro = diferenca_horas(autocarro);
figure(7)
plot(distancia_autocarro,tempo_autocarro,'o');
title('Relação do tempo com a distância de uma viagem de autocarro');
xlabel('Distância em km');
ylabel('Tempo de viagem (HH:MM)');
set(gca(),'yticklabel',horas_forma_corretas,'fontsize',11);

%gráfico distância tempo a pé
horas_corretas = [0,0.01,0.02,0.03,0.04,0.05];
horas_forma_corretas = datestr(horas_corretas,'HH:MM');
pe = strcmp(meio_transporte,'Pé');
distancia_pe = distancia_percorrida(pe);
tempo_pe = diferenca_horas(pe);
figure(8)
plot(distancia_pe,tempo_pe,'o');
axis([0,6]);
title('Relação do tempo com a distância de uma viagem a pé');
xlabel('Distância em km');
ylabel('Tempo de viagem (HH:MM)');
set(gca(),'yticklabel',horas_forma_corretas,'fontsize',11);

%gráfico meio de transporte vs distancia
meio_transporte=B(8:110,12);
distancia_percorrida=A(7:109,11);
figure(9)
%plot(meio_transporte, distancia_percorrida,'o');
title('Gráfico distância vs meio de transporte');
xlabel('Meios de transporte');
ylabel('Distância em km');
set(gca(),'xtick',[1 2 3 4],'xticklabel',{'Autocarro','Automóvel','Metro','Pé'},'fontsize',16);

%boxplot idade por concelho inicial
concelho_partida=B(8:110,7);
idade_pacos = idade(strcmp(concelho_partida,'Paços de Ferreira'));
idade_gaia = idade(strcmp(concelho_partida,'Vila Nova de Gaia'));
idade_porto = idade(strcmp(concelho_partida,'Porto'));
idade_guima = idade(strcmp(concelho_partida,'Guimarães'));
idade_cp = idade(strcmp(concelho_partida,'Castelo de Paiva'));
idade_maia = idade(strcmp(concelho_partida,'Maia'));
idade_valongo = idade(strcmp(concelho_partida,'Valongo'));
idade_pena = idade(strcmp(concelho_partida,'Penafiel'));
idade_aveiro = idade(strcmp(concelho_partida,'Aveiro'));
idade_cinfa = idade(strcmp(concelho_partida,'Cinfães'));
idade_matosas = idade(strcmp(concelho_partida,'Matosinhos'));
idade_braga = idade(strcmp(concelho_partida,'Braga'));
idade_varza = idade(strcmp(concelho_partida,'Póvoa de Varzim'));
idade_gondomar = idade(strcmp(concelho_partida,'Gondomar'));
figure(10)
axis([0,10]);
boxplot({idade_gaia, idade_guima, idade_pacos, idade_porto, idade_cp, idade_maia, idade_matosas, idade_varza});
set(gca(),'xtick',[ 1 2 3 4 5 6 7 8], 'xticklabel', {'Gaia','Guimarães','Paços de Ferreira','Porto','Castelo de Paiva','Maia','Matosinhos','Varzim'},'fontsize',12);
title('Boxplot: Idade por Concelho de Partida');
xlabel('Concelhos de Partida');

% gráfico distancia percorrida vs idade
figure(11)
plot(distancia_percorrida,idade,'o');
xlabel('Distância percorrida em km');
ylabel('Idade dos individuos observados');
title('Gráfico distância percorrida por idade');
set(gca(),'fontsize',12);

%subgráficos distancia percorrida vs idade
figure(12)
subplot(1,3,1)
idade30 = idade(idade < 30);
distancia_percorrida30 = distancia_percorrida( idade < 30);
plot(distancia_percorrida30,idade30,'x')
xlabel('Distância percorrida em km');
ylabel('Idade dos individuos observados');
title('Gráfico distância percorrida por idade menor do que 30 anos');
set(gca(),'fontsize',12);

%subgráficos distancia percorrida vs idade
subplot(1,3,2)
idade60 = idade(idade < 60 & idade >= 30);
distancia_percorrida60 = distancia_percorrida(idade < 60 & idade >= 30);
plot(distancia_percorrida60,idade60,'x')
xlabel('Distância percorrida em km');
ylabel('Idade dos individuos observados');
title('Gráfico distância percorrida por idade entre 60 e 30 anos');
set(gca(),'fontsize',12);

%subgráficos distancia percorrida vs idade
subplot(1,3,3)
idade90 = idade(idade < 90 & idade >= 60);
distancia_percorrida90 = distancia_percorrida(idade < 90 & idade >= 60);
plot(distancia_percorrida90,idade90,'x')
xlabel('Distância percorrida em km');
ylabel('Idade dos individuos observados');
title('Gráfico distância percorrida por idade entre 90 e 60 anos');
set(gca(),'fontsize',12);

%medidas amostrais das horas de viagem
media_horas =mean(diferenca_horas);
media_horas_formatadas = datestr(media_horas,'HH:MM');
desvio_padrao_horas = std(diferenca_horas);
desvio_padrao_horas_formatadas  = datestr (desvio_padrao_horas,'HH:MM');
variancia_horas = var(diferenca_horas);
variancia_horas_formatadas = datestr (variancia_horas,'HH:MM:SS');
mediana_horas = median(diferenca_horas);
mediana_horas_formatadas = datestr(mediana_horas,'HH:MM');
Q1_horas = prctile(diferenca_horas,25);
Q3_horas = prctile(diferenca_horas,75);
Q1_horas_formatadas = datestr(Q1_horas,'HH:MM');
Q3_horas_formatadas = datestr(Q3_horas,'HH:MM');
IQR_horas = Q3_horas- Q1_horas;
IQR_horas_formatadas = datestr(IQR_horas,'HH:MM');
valormaximo_horas = max(diferenca_horas);
valormaximo_horas_formatadas = datestr(valormaximo_horas,'HH:MM');
valorminimo_horas = min(diferenca_horas);
valorminimo_horas_formatadas = datestr(valorminimo_horas,'HH:MM');
amplitude_horas = valormaximo_horas-valorminimo_horas;
amplitude_horas_formatadas = datestr(amplitude_horas,'HH:MM');

%boxplot do tempo de viagem
horas_corretas = [0,0.02,0.04,0.06,0.08,0.1];
figure(13)
boxplot(diferenca_horas)
axis([0,2]);
horas_forma_corretas = datestr(horas_corretas,'HH:MM');
set(gca (),'xtick',[1],'xticklabel','Viagens dos individuos','yticklabel',horas_forma_corretas,'fontsize',12);
ylabel('Duração (HH:MM)');
title('Boxplot: Duração da viagem');

%histograma distancia percorrida por dia util
dia_util=B(8:110,3);
distancia_dia_util = distancia_percorrida(strcmp(dia_util,'Sim'));
distancia_dia_nao_util = distancia_percorrida(strcmp(dia_util,'Não'));
figure(14)
boxplot({distancia_dia_util,distancia_dia_nao_util});
axis([0,3]);
ylabel('Distância em km');
set(gca(),'xticklabel',{'Dia Útil','Dia não Útil'},'fontsize',12);
title('Boxplot da distância percorrida por dia útil ou não útil');

%boxplot idade por dia util
idade_util = idade(strcmp(dia_util,'Sim'));
idade_nao_util = idade(strcmp(dia_util,'Não'));
figure(15)
boxplot({idade_util,idade_nao_util});
axis([0,3]);
ylabel('Idade');
set(gca(),'xticklabel',{'Dia Útil','Dia não Útil'},'fontsize',13);
title('Distribuição de Idades por Tipo de Dia (Útil e Não Útil)');

%histograma distancia percorrida por concelho de partida
num_pacos = sum(strcmp(concelho_partida, 'Paços de Ferreira') .* distancia_percorrida);
num_gaia = sum(strcmp(concelho_partida, 'Vila Nova de Gaia') .* distancia_percorrida);
num_porto = sum(strcmp(concelho_partida, 'Porto') .* distancia_percorrida);
num_guima = sum(strcmp(concelho_partida, 'Guimarães') .* distancia_percorrida);
num_paiva = sum(strcmp(concelho_partida, 'Castelo de Paiva') .* distancia_percorrida);
num_maia = sum(strcmp(concelho_partida, 'Maia') .* distancia_percorrida);
num_valongo = sum(strcmp(concelho_partida, 'Valongo') .* distancia_percorrida);
num_penafiel = sum(strcmp(concelho_partida, 'Penafiel') .* distancia_percorrida);
num_aveiro = sum(strcmp(concelho_partida, 'Aveiro') .* distancia_percorrida);
num_cinfaes = sum(strcmp(concelho_partida, 'Cinfães') .* distancia_percorrida);
num_matosinhos = sum(strcmp(concelho_partida, 'Matosinhos') .* distancia_percorrida);
num_braga = sum(strcmp(concelho_partida, 'Braga') .* distancia_percorrida);
num_varzim = sum(strcmp(concelho_partida, 'Póvoa de Varzim') .* distancia_percorrida);
num_gondomar = sum(strcmp(concelho_partida, 'Gondomar') .* distancia_percorrida);
x_labels_cities = {'PF', 'Gaia', 'Porto', 'Guimarães', 'CP', ...
    'Maia', 'Valongo', 'Penafiel', 'Aveiro', 'Cinfães', 'Matosinhos', 'Braga', ...
    'PV', 'Gondomar'};
y_values_cities = [num_pacos, num_gaia, num_porto, num_guima, num_paiva, num_maia, num_valongo, ...
    num_penafiel, num_aveiro, num_cinfaes, num_matosinhos, num_braga, num_varzim, num_gondomar];
figure;
bar(y_values_cities);
title('Distância percorrida por concelho de partida');
xlabel('Concelhos de partida');
ylabel('Distância percorrida (Km)');
set(gca, 'XTick', 1:length(x_labels_cities), 'XTickLabel', x_labels_cities);
xtickangle(45);
text(15,120,'PF - Paços de Ferreira');
text(15,130,'PF - Paços de Ferreira');
text(15,140,'PF - Paços de Ferreira');

%histograma distancia percorrida por concelho de chegada
num_pacos2 = sum(strcmp(concelho_chegada, 'Paços de Ferreira') .* distancia_percorrida);
num_gaia2 = sum(strcmp(concelho_chegada, 'Vila Nova de Gaia') .* distancia_percorrida);
num_porto2 = sum(strcmp(concelho_chegada, 'Porto') .* distancia_percorrida);
num_guima2 = sum(strcmp(concelho_chegada, 'Guimarães') .* distancia_percorrida);
num_paiva2 = sum(strcmp(concelho_chegada, 'Castelo de Paiva') .* distancia_percorrida);
num_maia2 = sum(strcmp(concelho_chegada, 'Maia') .* distancia_percorrida);
num_valongo2 = sum(strcmp(concelho_chegada, 'Valongo') .* distancia_percorrida);
num_penafiel2 = sum(strcmp(concelho_chegada, 'Penafiel') .* distancia_percorrida);
num_aveiro2 = sum(strcmp(concelho_chegada, 'Aveiro') .* distancia_percorrida);
num_cinfaes2 = sum(strcmp(concelho_chegada, 'Cinfães') .* distancia_percorrida);
num_matosinhos2 = sum(strcmp(concelho_chegada, 'Matosinhos') .* distancia_percorrida);
num_santo2 = sum(strcmp(concelho_chegada, 'Santo Tirso') .* distancia_percorrida);
num_vc2 = sum(strcmp(concelho_chegada, 'Vila do Conde') .* distancia_percorrida);
num_canedo2 = sum(strcmp(concelho_chegada, 'Canedo') .* distancia_percorrida);
num_marco2 = sum(strcmp(concelho_chegada, 'Marco de Canavezes') .* distancia_percorrida);
num_paredes2 = sum(strcmp(concelho_chegada, 'Paredes') .* distancia_percorrida);
num_fafe2 = sum(strcmp(concelho_chegada, 'Fafe') .* distancia_percorrida);
num_famalicao2 = sum(strcmp(concelho_chegada, 'Vila Nova de Famalicão') .* distancia_percorrida);
num_oliveira2 = sum(strcmp(concelho_chegada, 'Oliveira de Azeméis') .* distancia_percorrida);
x_labels_arrival = {'Paços de Ferreira', 'VN de Gaia', 'Porto', 'Guimarães', 'Castelo de Paiva', ...
    'Maia', 'Valongo', 'Penafiel', 'Aveiro', 'Cinfães', 'Matosinhos', 'Santo Tirso', ...
    'Vila do Conde', 'Canedo', 'Marco de Canavezes', 'Paredes', 'Fafe', 'VN de Famalicão', ...
    'O de Azeméis'};
y_values_arrival = [num_pacos2, num_gaia2, num_porto2, num_guima2, num_paiva2, num_maia2, num_valongo2, ...
    num_penafiel2, num_aveiro2, num_cinfaes2, num_matosinhos2, num_santo2, num_vc2, ...
    num_canedo2, num_marco2, num_paredes2, num_fafe2, num_famalicao2, num_oliveira2];
figure;
bar(y_values_arrival);
title('Distância percorrida por concelho de chegada');
xlabel('Concelhos de chegada');
ylabel('Distância percorrida (Km)');
set(gca, 'XTick', 1:length(x_labels_arrival), 'XTickLabel', x_labels_arrival);
xtickangle(45);




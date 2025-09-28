use "C:\Users\ConstanzaJavieraReye\Dropbox\Espacio familiar\Maule inteligente\4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear
set dp comma

tab Q_3
count if Q_3>5
list Q_3 in 1/26
inspect Q_3
inspec T_Q_26_1
inspect T_Q_35_5
codebook T_Q_35_5
summarize Q_3 Q_32 Q_32_S T_Q_34_3_O1
global xlist1 "T_Q_38_1 T_Q_38_4 T_Q_39_2"
sum $xlist1
sum Q_3 - Q_25_S
tab T_Q_26_1 if Q_3 != 5
tab T_Q_26_1 if Q_3 == 5
table Q_3, contents(mean T_Q_26_1) row
table Q_3, stat(percent)
table Q_3, stat(mean)
table Q_3, statistic(mean T_Q_26_1) statistic(sd T_Q_26_1 )
table Q_3, statistic(mean T_Q_26_1 T_Q_48_2 T_Q_51_1 )
gen telcom = T_Q_26_1 + T_Q_26_4
gen telcom2 = T_Q_26_1 / T_Q_26_4
egen telcom3 = rsum ( T_Q_26_1 T_Q_26_4)
egen telcom3 = mean ( T_Q_26_1 T_Q_26_4)
egen telcom4 = mean ( T_Q_26_1 T_Q_26_4)
egen telcom5 = mean ( T_Q_26_1 T_Q_26_4)
egen telcom6 = rmean ( T_Q_26_1 T_Q_26_4)
tab telcom6
by Q_3, sort: egen msmart = mean( T_Q_26_1 )
tab Q_3 msmart
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1
tab t
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1 if t==2015
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1 if t==2018
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1 if t==2022
tab Q_3
sum T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1 if t==2022 & Q_3==9
table Q_3, statistic(mean T_Q_45_1_O1 T_Q_45_2_O1 T_Q_45_3_O1 T_Q_45_4_O1 T_Q_45_5_O1 T_Q_45_6_O1)
tab T_Q_45_1_01
tab T_Q_45_1_O1
gen interes_csnat = (T_Q_45_1_O1 == 4)
tab interes_csnat
table Q_3, statistic(mean interes_csnat)
table Q_3, statistic(count interes_csnat)
table Q_3, statistic(sum interes_csnat)
table Q_3, statistic(count interes_csnat) if t==2022
table Q_3 if t==2022, statistic(count interes_csnat)
table Q_3 if t == 2022, statistic(sum interes_csnat)
table Q_3 if t==2022, statistic(mean interes_csnat)
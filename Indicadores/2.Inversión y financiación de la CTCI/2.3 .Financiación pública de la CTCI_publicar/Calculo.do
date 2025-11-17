clear
set dp comma
*use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD4_Financiación pública del Maule\10.Base nacional corregida\06. BBDD FINANCIACION Nacional_2013-2023_INTEGRADA.dta"
use "C:\Users\Usuario\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\2.Inversión y financiación de la CTCI\2.3 .Financiación pública de la CTCI_publicar\Base de Datos_ajustada 27.10.25.dta", clear
/* MONTO_TOTAL_PROYECTO_Defl o MONTO_TOTAL_PROYECTO_IMASD_Defl (incluye el monto de la ley de I+D de CORFO_INNOVA)

MONTO_TOTAL_SOLICITADO_Defl

MONTO_TOTAL_SOLICITA_IMASD_Defl  (incluye el monto de la ley de I+D de CORFO_INNOVA)
*/

gen reg=	1	if Region==	1
replace reg=	2	if Region==2
replace reg=	3	if Region==3
replace reg=	4	if Region==4
replace reg=	5	if Region==5
replace reg=	6	if Region==6
replace reg=	7	if Region==7
replace reg=	8	if Region==8
replace reg=	9	if Region==9
replace reg=	10	if Region==10
replace reg=	11	if Region==11
replace reg=	12	if Region==12
replace reg=	13	if Region==13
replace reg=	14	if Region==14
replace reg=	15	if Region==15
replace reg=	16	if Region==16
replace reg=	17	if Region==17

tab reg
drop if ENTIDAD==5
drop if ENTIDAD==7
drop if ENTIDAD==8

*FIN-2.3.1_G1 Monto financiado_ajustado
**# Bookmark #24
table reg t , statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)

*FIN-2.3.2_Grafico 1 Número de proyectos
gen contar=1
table reg t , statistic(count contar)

*FIN-2.3.1_G2 Monto financiado agencia_ajustado
table t ENTIDAD if reg==7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl )
table t ENTIDAD if reg==7, statistic(sum contar)

*FIN-2.3.2_Grafico 2 Proyectos_por agencia
table ENTIDAD t if reg==7, contents(sum contar )
table ENTIDAD t, contents(sum contar )

*Tipo de entidad ejecutora
table Tipo_EPOSTULANTE t if reg==7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)
table Tipo_EPOSTULANTE t if reg==7, statistic(sum contar)

*Instrumentos
gen instrumento=INSTRUMENTO
replace instrumento=PROGRAMA if INSTRUMENTO==""
replace instrumento=INSTRUMENTO_HOMOLOGADO if ENTIDAD==3
replace instrumento="FIC-R" if instrumento==""

codebook instrumento

encode clasifica_instrumentosOMI, gen(instrumentosOMI)

*instrumento

table instrumentosOMI if Region == 7, statistic(sum contar)

table instrumentosOMI if Region == 7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)
table instrumentosOMI , statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)

*AREA DE LA CIENCIA
encode AREA_CIENCIA, gen(AREA_CIENCIA_)

table AREA_CIENCIA_ t if reg==7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)
table AREA_CIENCIA_ t if reg==7, statistic(sum contar)




*Emprendimiento, innovación e investigación
gen emp=(instrumentosOMI==2 | instrumentosOMI==12 | instrumentosOMI==14)
tab emp
table t if emp==1 &  Region == 7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)
table t if emp==1 , statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)

*Innova
gen inn=(instrumentosOMI==2 | instrumentosOMI==12 | instrumentosOMI==14)
tab inn
table t if inn==1 &  Region == 7, statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)
table t if inn==1 , statistic(sum MONTO_TOTAL_SOLICITA_IMASD_Defl)

*ACTI

gen otrac=	"Emprendimiento	" if instrumentosOMI==	1
replace otrac=	"Innovación	" if instrumentosOMI==	2
replace otrac=	"Innovación	" if instrumentosOMI==	3
replace otrac=	"Investigación	" if instrumentosOMI==	4
replace otrac=	"Investigación	" if instrumentosOMI==	5
replace otrac=	"Innovación	" if instrumentosOMI==	6
replace otrac=	"Formación	" if instrumentosOMI==	7
replace otrac=	"Apropiación CTCI	" if instrumentosOMI==	8
replace otrac=	"Investigación	" if instrumentosOMI==	9
replace otrac=	"Investigación	" if instrumentosOMI==	10
replace otrac=	"Emprendimiento	" if instrumentosOMI==	11
replace otrac=	"Investigación	" if instrumentosOMI==	12
replace otrac=	"Emprendimiento	" if instrumentosOMI==	13
replace otrac=	"Innovación	" if instrumentosOMI==	14
replace otrac=	"Innovación	" if instrumentosOMI==	15
replace otrac=	"Investigación	" if instrumentosOMI==	16
replace otrac=	"Investigación	" if instrumentosOMI==	17
replace otrac=	"Innovación	" if instrumentosOMI==	18
replace otrac=	"Investigación	" if instrumentosOMI==	19
replace otrac=	"Formación	" if instrumentosOMI==	20
replace otrac=	"Apropiación CTCI	" if instrumentosOMI==	21
replace otrac=	"Investigación	" if instrumentosOMI==	22
replace otrac=	"Investigación	" if instrumentosOMI==	23
tab instrumentosOMI otrac 


*genero
table t genero_director  if Region == 7

 






































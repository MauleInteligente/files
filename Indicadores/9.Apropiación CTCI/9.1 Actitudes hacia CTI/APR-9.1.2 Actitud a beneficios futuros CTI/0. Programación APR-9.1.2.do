*################################################################################################
* APR-9.1.2 Personas que perciben beneficios futuros de la CTI
*################################################################################################
*Fórmula: APR-1.2 = (personas que perciben de manera positiva los beneficios potenciales de la CTI a futuro/Total personas encuestadas)x100
*#Borramos memoria, carga de resultados sin interrupciones y decimal point (,)
clear
set more off
set dp comma, permanently
* Paso 1:  Llamando base de datos BD24
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD24_Encuesta Nacional de Percepción Social de la CTCI\BD procesada\BD EPSCT 2015-2018-2022 homologada.dta", clear

* Paso 2: Generando variables a utilizar para el indicador
//Q_47: Entiendo beneficio como las consecuencias positivas que produce un evento. ¿Cuántos beneficios traerá para nuestro mundo el desarrollo de la ciencia y la tecnología en los próximos 20 años?
***
*Creando variable BeneficiosCTI con opción "Muchos beneficios" 2 "Bastantes beneficios"
g 		BeneficiosCTI=(Q_47==1|Q_47==2) //persona indica que le interesa la CTI
*Ajustando variable BeneficiosCTI con factor de expansión
replace BeneficiosCTI = BeneficiosCTI * FEXPpers
***
* Generando total personas encuestadas
g Encuestados=1
tab Encuestados t
*Ajustando variable Encuestados con factor de expansión
replace Encuestados = Encuestados * FEXPpers
***
* Renombrando variable Q_3 como Region
tab Q_3
rename Q_3 Region
tab Region


* Paso 3: Calculando número de personas que perciben beneficios positivos en CTI
table (Region) (t), stat(sum BeneficiosCTI) nformat(%10.0fc)
table (Region) (t), stat(sum Encuestados) nformat(%10.0fc)

* Paso 4: Aplicando collapse de BeneficiosCTI por región y año 
collapse (sum) BeneficiosCTI Encuestados, by (t Region RangoEdad)
format %10.0fc BeneficiosCTI Encuestados

* Paso 5: Generando indicador
g PersonasBeneficios_CTI=BeneficiosCTI/Encuestados //personas que perciben de manera positiva los beneficios potenciales de la CTI a futuro/Total personas encuestadas
format %5.3fc PersonasBeneficios_CTI 

sort t Region
***
export excel using "4.3 Indicadores\9.Apropiación CTCI\9.1 Indicadores de actitudes hacia CTI\APR-9.1.2 Actitud a beneficios futuros CTI\1.APR-9.1.2_Beneficios futuros CTI_calculo.xlsx", sheet("APR-1.2", modify) firstrow(variables) keepcellfmt



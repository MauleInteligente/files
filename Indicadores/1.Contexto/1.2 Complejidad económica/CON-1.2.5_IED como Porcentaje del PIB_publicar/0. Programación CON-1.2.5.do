*############################################################################################
* CON-10 IED como Porcentaje del PIB
*############################################################################################
* Paso 1:  Llamando base de datos BD9-1
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD9_Sector Externo\BD9-1_Inversión Extranjera Directa (IED)\BD procesada\BD9-1_IED_Corriente.dta", clear

* Paso 2: Cruzando la base de datos con PIB a pesos corrientes
merge 1:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD original\BD3-1-1 PIBRegional_PCorrientes2018_CON-10.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            22
        from master                        11  (_merge==1)
        from using                         11  (_merge==2)

    Matched                               132  (_merge==3)
    -----------------------------------------
*/
**Generando IED y PIB en millones de pesos
replace IED=IED/1000000
replace PIB=PIB/1000000

**Generando IED Nacional por año
bysort t: egen IEDNacional= total(IED)
format %20.0fc IEDNacional
sort t Region
replace IED=IEDNacional if Region==17
drop if _merge==1
drop _merge IEDNacional
**Generando labels a cada categoría por región
tab Region
label values Region Regions
label	def	Regions 1 "Tarapacá y Arica / Parinacota" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'Higgins"  7 "Maule" 8 "Biobío / Ñuble" 9 "La Araucanía" 10 "Los Lagos / Los Ríos" 11 "Aysen / Magallanes" 13 "Metropolitana" 17 "Nacional",	modify

* Paso 3: Generando IED como % del PIB regional
g IED_PIB=(IED/PIB)*100
format %20.3fc IED_PIB
*drop IED PIB

* Paso 4: Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1.Contexto\1.2 Complejidad económica\CON-1.2.5_IED como Porcentaje del PIB_publicar\1.CON-1.2.5_IED como Porcentaje del PIB.xlsx", sheet("CON-10", modify) firstrow(variables) keepcellfmt































* Paso 2: Collapsando el monto exportado FOB/US por región y año
collapse (sum) MONTOFOBUS, by (AÑO REGIONORIGEN)

* Paso 3: Eliminando información sin región de origen identificada
tab REGIONORIGEN
drop if REGIONORIGEN=="Sin Región"|REGIONORIGEN=="Sin Información"|REGIONORIGEN=="Mercancías Extranjeras Nacionalizadas"

* Paso 4: Renombrando variables de interés
rename AÑO			 t
rename REGIONORIGEN	 Region
rename MONTOFOBUS	 ValorExportacionesUS

* Paso 5: Generando labels a cada cadegoría por región
replace Region="01" if Region=="Tarapacá" 
replace Region="02" if Region=="Antofagasta" 
replace Region="03" if Region=="Atacama" 
replace Region="04" if Region=="Coquimbo" 
replace Region="05" if Region=="Valparaíso" 
replace Region="06" if Region=="O'Higgins" 
replace Region="07" if Region=="El Maule" 
replace Region="08" if Region=="Biobío" 
replace Region="09" if Region=="La Araucanía" 
replace Region="10" if Region=="Los Lagos" 
replace Region="11" if Region=="Aysén del General C.I. del Campo" 
replace Region="12" if Region=="Magallanes y Antártica Chilena" 
replace Region="13" if Region=="Metropolitana" 
replace Region="14" if Region=="Los Ríos" 
replace Region="15" if Region=="Arica y Parinacota" 
replace Region="16" if Region=="Ñuble" 
destring Region, replace
label values Region Regions
label	def	Regions 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'higgins"  7 "Maule" 8 "Biobío" 9 "La Araucania" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble",	modify

save "BD procesada\BD3-2_PIBRegionalActividad_Deflactado2022.dta", replace

* 5.1 Dando formato a los valores de productividad (que tengan 0 a la izquierda, en total 6 digitos y máximo 5 digitos a la derecha)
format %06,5f ProductividadLaboralMineria
order Region t ProductividadLaboralMineria

* Paso 6: Exportando los resultados a formato xlsx y csv
export excel using "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1. Contexto\1. Aspectos macroeconómicos\CON-1 Productividad Laboral con Minería\CON-1 ProductividadLaboralRegionalMinería.xlsx", sheet("CON-1") firstrow(variables) replace

export excel using "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1. Contexto\1. Aspectos macroeconómicos\CON-1 Productividad Laboral con Minería\CON-1 ProductividadLaboralRegionalMinería.xlsx", sheet("CON-1") sheetmodify firstrow(variables) keepcellfmt



*export delimited using "C:\Users\user\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\1. Contexto\1. Aspectos macroeconómicos\CON-1 Productividad Laboral con Minería\CON-1 ProductividadLaboralRegionalMinería.csv"






*************************************************************************************
*INN-8_Inversión empresarial en I+D intramuros
*************************************************************************************

********************************************************************
* 1. Inversión empresarial en I+D por actividad económica
********************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD1_Encuesta Gasto y Personal I+D\BD procesada\BD1_Gasto&PersonalI+D_2013-2022.dta", clear
*0.1) Filtrar unidad_declarante==4 --> "Empresas"
tab unidad_declarante
keep if unidad_declarante==4

*1.1) Calculando el personal en I+D por región (% región*Gasto en I+D intramuros)
g GastoIDIntra_Arica				= (c3039/100) * c3020
g GastoIDIntra_Tarapaca				= (c3040/100) * c3020
g GastoIDIntra_Antofagasta			= (c3041/100) * c3020
g GastoIDIntra_Atacama				= (c3042/100) * c3020	
g GastoIDIntra_Coquimbo				= (c3043/100) * c3020
g GastoIDIntra_Valparaiso			= (c3044/100) * c3020			
g GastoIDIntra_Ohiggins				= (c3045/100) * c3020				
g GastoIDIntra_Maule				= (c3046/100) * c3020
g GastoIDIntra_Nuble				= (c3140/100) * c3020
g GastoIDIntra_Biobio				= (c3047/100) * c3020
g GastoIDIntra_Araucania			= (c3048/100) * c3020
g GastoIDIntra_LosRios				= (c3049/100) * c3020
g GastoIDIntra_LosLagos				= (c3050/100) * c3020
g GastoIDIntra_Aisen				= (c3051/100) * c3020
g GastoIDIntra_Magallanes			= (c3052/100) * c3020		
g GastoIDIntra_Metropolitana		= (c3053/100) * c3020	


*1.2) Calculando gasto en I+D intramuros por región con factor de expansión y pasando de miles a millones de pesos 
foreach var in Arica Tarapaca Antofagasta Atacama Coquimbo Valparaiso Ohiggins Maule Nuble Biobio Araucania LosRios LosLagos Aisen Magallanes Metropolitana {
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*factor_expansion) if t>=2021
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*1000)/1000000
format %20.0fc GastoIDIntra_`var'
}

*1.3) Collapsando la base por región y año
collapse (sum) GastoIDIntra_* , by(t ActividadEconomica)
//Se genera variable del gasto en I+D intramuros nacional 
egen GastoIDIntra_Nacional= rsum(GastoIDIntra_Arica-GastoIDIntra_Metropolitana)
format %20.0fc GastoIDIntra_Nacional

*1.4) Renombrar las variables para reshape
**Personal en I+D
rename GastoIDIntra_Arica 				GastoIDIntramuros15	
rename GastoIDIntra_Tarapaca 			GastoIDIntramuros1
rename GastoIDIntra_Antofagasta 		GastoIDIntramuros2
rename GastoIDIntra_Atacama 			GastoIDIntramuros3
rename GastoIDIntra_Coquimbo 			GastoIDIntramuros4
rename GastoIDIntra_Valparaiso 			GastoIDIntramuros5
rename GastoIDIntra_Ohiggins 			GastoIDIntramuros6
rename GastoIDIntra_Maule 				GastoIDIntramuros7
rename GastoIDIntra_Nuble 				GastoIDIntramuros16
rename GastoIDIntra_Biobio 				GastoIDIntramuros8
rename GastoIDIntra_Araucania 			GastoIDIntramuros9
rename GastoIDIntra_LosRios 			GastoIDIntramuros14
rename GastoIDIntra_LosLagos 			GastoIDIntramuros10
rename GastoIDIntra_Aisen 				GastoIDIntramuros11
rename GastoIDIntra_Magallanes 			GastoIDIntramuros12
rename GastoIDIntra_Metropolitana 		GastoIDIntramuros13
rename GastoIDIntra_Nacional			GastoIDIntramuros17

*1.5) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long GastoIDIntramuros, i(t ActividadEconomica) j(Region)
format %20.0fc GastoIDIntramuros
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify
tab Region

*1.6) Ordenar variables y observaciones
order t Region ActividadEconomica GastoIDIntramuros
sort t Region ActividadEconomica

*1.7) Cruzando la base con el deflactor del PIB 2022
merge m:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-0_Deflactor PIB Regiones 2022_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            17
        from master                         0  (_merge==1)
        from using                         17  (_merge==2)

    Matched                             2.414  (_merge==3)
    -----------------------------------------
*/
drop if _merge==2
drop _merge
sort t Region

*1.8) Creando variable gasto empresarial intramuros deflactada
g GastoIDIntramurosDeflactado=GastoIDIntramuros/Deflactor
format %20.0fc GastoIDIntramurosDeflactado
drop GastoIDIntramuros Deflactor

*1.9) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.2 Inversión en innovación\INN-6.2.8_Inversión empresasial I+D Intra\1. INN-8 Inversión emp. I+D intra x sector.xlsx", sheet("INN-8", modify) firstrow(variables) keepcellfmt



**************************************************************************
* 2. Inversión empresarial en I+D por tipo de recurso (público o privado)
**************************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD1_Encuesta Gasto y Personal I+D\BD procesada\BD1_Gasto&PersonalI+D_2013-2022.dta", clear
*0.1) Filtrar unidad_declarante==4 --> "Empresas"
tab unidad_declarante
keep if unidad_declarante==4

*1.1) Calculando el personal en I+D por región (% región*Gasto en I+D intramuros)
g GastoIDIntra_Arica				= (c3039/100) * c3020
g GastoIDIntra_Tarapaca				= (c3040/100) * c3020
g GastoIDIntra_Antofagasta			= (c3041/100) * c3020
g GastoIDIntra_Atacama				= (c3042/100) * c3020	
g GastoIDIntra_Coquimbo				= (c3043/100) * c3020
g GastoIDIntra_Valparaiso			= (c3044/100) * c3020			
g GastoIDIntra_Ohiggins				= (c3045/100) * c3020				
g GastoIDIntra_Maule				= (c3046/100) * c3020
g GastoIDIntra_Nuble				= (c3140/100) * c3020
g GastoIDIntra_Biobio				= (c3047/100) * c3020
g GastoIDIntra_Araucania			= (c3048/100) * c3020
g GastoIDIntra_LosRios				= (c3049/100) * c3020
g GastoIDIntra_LosLagos				= (c3050/100) * c3020
g GastoIDIntra_Aisen				= (c3051/100) * c3020
g GastoIDIntra_Magallanes			= (c3052/100) * c3020		
g GastoIDIntra_Metropolitana		= (c3053/100) * c3020	


*1.2) Calculando gasto en I+D intramuros por región con factor de expansión
foreach var in Arica Tarapaca Antofagasta Atacama Coquimbo Valparaiso Ohiggins Maule Nuble Biobio Araucania LosRios LosLagos Aisen Magallanes Metropolitana {
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*factor_expansion) if t>=2021
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*1000)/1000000
format %20.0fc GastoIDIntra_`var'
}

*1.3) Generando variable tipo de recuso y Collapsando base
g TipoRecurso=(a1019!=7)
//Se collapsa la base
collapse (sum) GastoIDIntra_* , by(t TipoRecurso)
//Asignar labels a cada tipo de recurso
label values TipoRecurso TipoRecursos
label	def	TipoRecursos 0 "Público" 1 "Privado",	modify


*1.4) Renombrar las variables para reshape
//Se genera variable del gasto en I+D intramuros nacional 
egen GastoIDIntra_Nacional= rsum(GastoIDIntra_Arica-GastoIDIntra_Metropolitana)
format %20.0fc GastoIDIntra_Nacional
**Gasto en I+D intramuros
rename GastoIDIntra_Arica 				GastoIDIntramuros15	
rename GastoIDIntra_Tarapaca 			GastoIDIntramuros1
rename GastoIDIntra_Antofagasta 		GastoIDIntramuros2
rename GastoIDIntra_Atacama 			GastoIDIntramuros3
rename GastoIDIntra_Coquimbo 			GastoIDIntramuros4
rename GastoIDIntra_Valparaiso 			GastoIDIntramuros5
rename GastoIDIntra_Ohiggins 			GastoIDIntramuros6
rename GastoIDIntra_Maule 				GastoIDIntramuros7
rename GastoIDIntra_Nuble 				GastoIDIntramuros16
rename GastoIDIntra_Biobio 				GastoIDIntramuros8
rename GastoIDIntra_Araucania 			GastoIDIntramuros9
rename GastoIDIntra_LosRios 			GastoIDIntramuros14
rename GastoIDIntra_LosLagos 			GastoIDIntramuros10
rename GastoIDIntra_Aisen 				GastoIDIntramuros11
rename GastoIDIntra_Magallanes 			GastoIDIntramuros12
rename GastoIDIntra_Metropolitana 		GastoIDIntramuros13
rename GastoIDIntra_Nacional			GastoIDIntramuros17

*1.5) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long GastoIDIntramuros, i(t TipoRecurso) j(Region)
format %20.0fc GastoIDIntramuros
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify
tab Region

*1.6) Ordenar variables y observaciones
order t Region TipoRecurso GastoIDIntramuros
sort t Region TipoRecurso

*1.7) Cruzando la base con el deflactor del PIB 2022
merge m:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-0_Deflactor PIB Regiones 2022_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            17
        from master                         0  (_merge==1)
        from using                         17  (_merge==2)

    Matched                             2.414  (_merge==3)
    -----------------------------------------
*/
drop if _merge==2
drop _merge
sort t Region

*1.8) Creando variable gasto empresarial intramuros deflactada
g GastoIDIntramurosDeflactado=GastoIDIntramuros/Deflactor
format %20.0fc GastoIDIntramurosDeflactado
drop GastoIDIntramuros Deflactor

*1.9) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.2 Inversión en innovación\INN-6.2.8_Inversión empresasial I+D Intra\2. INN-8 Inversión emp. I+D intra x recurso.xlsx", sheet("INN-8", modify) firstrow(variables) keepcellfmt




*********************************************************************************
* 3. Inversión empresarial en I+D por origen del capital (nacional o extranjero)
*********************************************************************************
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente"
use "4.2 Documentación de bases de datos\BD1_Encuesta Gasto y Personal I+D\BD procesada\BD1_Gasto&PersonalI+D_2013-2022.dta", clear
*0.1) Filtrar unidad_declarante==4 --> "Empresas"
tab unidad_declarante
keep if unidad_declarante==4

*1.1) Calculando el personal en I+D por región (% región*Gasto en I+D intramuros)
g GastoIDIntra_Arica				= (c3039/100) * c3020
g GastoIDIntra_Tarapaca				= (c3040/100) * c3020
g GastoIDIntra_Antofagasta			= (c3041/100) * c3020
g GastoIDIntra_Atacama				= (c3042/100) * c3020	
g GastoIDIntra_Coquimbo				= (c3043/100) * c3020
g GastoIDIntra_Valparaiso			= (c3044/100) * c3020			
g GastoIDIntra_Ohiggins				= (c3045/100) * c3020				
g GastoIDIntra_Maule				= (c3046/100) * c3020
g GastoIDIntra_Nuble				= (c3140/100) * c3020
g GastoIDIntra_Biobio				= (c3047/100) * c3020
g GastoIDIntra_Araucania			= (c3048/100) * c3020
g GastoIDIntra_LosRios				= (c3049/100) * c3020
g GastoIDIntra_LosLagos				= (c3050/100) * c3020
g GastoIDIntra_Aisen				= (c3051/100) * c3020
g GastoIDIntra_Magallanes			= (c3052/100) * c3020		
g GastoIDIntra_Metropolitana		= (c3053/100) * c3020	


*1.2) Calculando gasto en I+D intramuros por región con factor de expansión
foreach var in Arica Tarapaca Antofagasta Atacama Coquimbo Valparaiso Ohiggins Maule Nuble Biobio Araucania LosRios LosLagos Aisen Magallanes Metropolitana {
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*factor_expansion) if t>=2021
replace GastoIDIntra_`var'= (GastoIDIntra_`var'*1000)/1000000
format %20.0fc GastoIDIntra_`var'
}

*1.3) Generando variable tipo de recuso y Collapsando base
g OrigenCapital=(a1035>=50)
//Se collapsa la base
collapse (sum) GastoIDIntra_* , by(t OrigenCapital)
//Asignar labels a cada tipo de recurso
label values OrigenCapital OrigenCapitals
label	def	OrigenCapitals 0 "Nacional" 1 "Extranjero",	modify

*1.4) Renombrar las variables para reshape
//Se genera variable del gasto en I+D intramuros nacional 
egen GastoIDIntra_Nacional= rsum(GastoIDIntra_Arica-GastoIDIntra_Metropolitana)
format %20.0fc GastoIDIntra_Nacional
**Gasto en I+D intramuros
rename GastoIDIntra_Arica 				GastoIDIntramuros15	
rename GastoIDIntra_Tarapaca 			GastoIDIntramuros1
rename GastoIDIntra_Antofagasta 		GastoIDIntramuros2
rename GastoIDIntra_Atacama 			GastoIDIntramuros3
rename GastoIDIntra_Coquimbo 			GastoIDIntramuros4
rename GastoIDIntra_Valparaiso 			GastoIDIntramuros5
rename GastoIDIntra_Ohiggins 			GastoIDIntramuros6
rename GastoIDIntra_Maule 				GastoIDIntramuros7
rename GastoIDIntra_Nuble 				GastoIDIntramuros16
rename GastoIDIntra_Biobio 				GastoIDIntramuros8
rename GastoIDIntra_Araucania 			GastoIDIntramuros9
rename GastoIDIntra_LosRios 			GastoIDIntramuros14
rename GastoIDIntra_LosLagos 			GastoIDIntramuros10
rename GastoIDIntra_Aisen 				GastoIDIntramuros11
rename GastoIDIntra_Magallanes 			GastoIDIntramuros12
rename GastoIDIntra_Metropolitana 		GastoIDIntramuros13
rename GastoIDIntra_Nacional			GastoIDIntramuros17

*1.5) Aplicar reshape de los datos de ancho (wide) a largo (long)
reshape long GastoIDIntramuros, i(t OrigenCapital) j(Region)
format %20.0fc GastoIDIntramuros
*Asignar labels a cada región
format %02.0f Region
label values Region Regions
label	def	Regions 01 "Tarapacá" 02 "Antofagasta" 03 "Atacama" 04 "Coquimbo" 05 "Valparaíso" 06 "O'higgins" 07 "Maule" 08 "Biobío" 09 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "Nacional",	modify
tab Region

*1.6) Ordenar variables y observaciones
order t Region OrigenCapital GastoIDIntramuros
sort t Region OrigenCapital

*1.7) Cruzando la base con el deflactor del PIB 2022
merge m:1 t Region using "4.2 Documentación de bases de datos\BD3_Cuentas Nacionales Anuales\BD3-1_PIB Regional\BD procesada\BD3-0_Deflactor PIB Regiones 2022_Long.dta"
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                            17
        from master                         0  (_merge==1)
        from using                         17  (_merge==2)

    Matched                             2.414  (_merge==3)
    -----------------------------------------
*/
drop if _merge==2
drop _merge
sort t Region

*1.8) Creando variable gasto empresarial intramuros deflactada
g GastoIDIntramurosDeflactado=GastoIDIntramuros/Deflactor
format %20.0fc GastoIDIntramurosDeflactado
drop GastoIDIntramuros Deflactor

*1.9) Exportando los resultados a formato xlsx y csv
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.3 Indicadores\6.Innovación y emprendimiento\6.2 Inversión en innovación\INN-6.2.8_Inversión empresasial I+D Intra\3. INN-8  Inversión emp. I+D intra x origen.xlsx", sheet("INN-8", modify) firstrow(variables) keepcellfmt

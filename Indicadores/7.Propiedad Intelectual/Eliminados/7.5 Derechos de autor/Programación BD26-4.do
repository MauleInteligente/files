*************************************************************************************
*BD26-1 PATENTES
*************************************************************************************
********************************************************************
* 1) PATENTES SOLICITADAS
********************************************************************
* 1.1) Importando patentes solicitadas por año
clear
set more off
set dp comma
tempfile Patentes_Solicitadas
save `Patentes_Solicitadas', emptyok
local dir "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes"
local filelist ""2009" "2010" "2011" "2012" "2013" "2014" "2015" "2016" "2017" "2018" "2019" "2020" "2020" "2021" "2022" "2023""
foreach year of local filelist {
clear
import excel using `"`dir'/BD original/01. Solicitadas/Applications-`year'.xlsx"', sheet("Applications-`year'") firstrow clear // allstring antes de importar los archivos excel revisar uno a uno que el formato de la variable periodo sea fecha o personalizado "yyyy" para que los años en stata correspondan a los de excel
  	tostring FilingDate, replace format(%tdDD/NN/CCYY) force //cambiar el "periodo" de numérico a string 
	g t_Application= year(daily(FilingDate, "DMY")) //crear una nueva variable numérica "t" sólo con el año de los datos
	g FilingDate_= daily(FilingDate, "DMY")
	format FilingDate_ %tdDD/NN/CCYY
	drop FilingDate
	rename FilingDate_ FilingDate
	format %15.0g ApplicationNumber
        append using `Patentes_Solicitadas'
        save `Patentes_Solicitadas', replace
  }
  
 
*------------------------------------------------------------------------------------------------------------------------------
*1.2)Separando los inventores en nuevas columnas de acuerdo con el delimitador
**Creando nueva variable para no afectar la original
g Inventors_=Inventors
**Extraer solo los nombres de inventores
*Reemplazar múltiples veces los paréntesis hasta que todos desaparezcan
forvalues i = 1/130 {
    replace Inventors_ = regexr(Inventors_, "\([^)]*\)", "")
    replace Inventors_ = trim(Inventors_)  // Eliminar espacios extra después de cada eliminación
}
**Convertiendo separadores ".BR." y ";" en un único separador "|"
replace Inventors_ = subinstr(Inventors_, ".BR.", "|", .)
replace Inventors_ = subinstr(Inventors_, ";", "|", .)
replace Inventors_ = subinstr(Inventors_, "1)", "|", .)
replace Inventors_ = subinstr(Inventors_, "2)", "|", .)
replace Inventors_ = subinstr(Inventors_, "3)", "|", .)
*Reemplazar con "|" posibles separadores dobles causados por la conversión (ejemplo: "||")
replace Inventors_ = ustrregexra(Inventors_, "\s*\|\s*\|+\s*", "|")
*Eliminar símbolos o números atípicos si están al inicio o final de la observación
replace Inventors_ = regexr(Inventors_, "^[-123:.,)|]+", "")
replace Inventors_ = regexr(Inventors_, "[.,|]+$", "")
*Eliminar espacios en exceso alrededor de los separadores
replace Inventors_ = regexr(Inventors_, "[ ]*\|[ ]*", "|")  
**Estandarizando formato de las observaciones de la variables
replace Inventors_=ustrupper(trim(ustrregexra(ustrnormalize(Inventors_, "nfd"), "\p{Mark}", "" ))) //normalizando nombres en MAYÚSCULAS, sin tíldes, eliminando espacios al inicio y final
*Reemplazar múltiples espacios con un solo espacio
replace Inventors_ = ustrregexra(Inventors_, "\s{2,}", " ") 
*Dividir el contenido de la variable Inventors en múltiples columnas (variables) separadas por el delimitador deseado.
split Inventors_, parse("|") gen(Inv)
*Renombrar variable inventors_
rename Inventors_ Inventors_Clean

*1.3) Extrayendo países de inventores y separándolos por columnas
**Creando una variable vacía para almacenar los países
g Countries_Inv = ""
**Bucle para extraer todas las ocurrencias de países en paréntesis
gen Inventors_tmp = Inventors  // Copia temporal para no modificar la original
*Extraer todas las ocurrencias de países en paréntesis
forvalues i = 1/130 {  // Ajusta 200 si hay más países por observación
    replace Countries_Inv = trim(Countries_Inv + " " + regexs(1)) if regexm(Inventors_tmp, "\(([^)]+)\)")
    replace Inventors_tmp = regexr(Inventors_tmp, "\([^)]*\)", "") if regexm(Inventors_tmp, "\(([^)]+)\)")
}
drop Inventors_tmp
*Dividir el contenido de la variable Countries en múltiples columnas (variables) separadas por el delimitador deseado.
split Countries_Inv, parse(" ") gen(Country_Inv) 

*1.4) Identificando y codificando el género de los inventors
/**Instalando genderit ado, base de nombres femeninos y masculinos
net from "https://raw.githubusercontent.com/IES-platform/r4r_gender/master/genderit/STATA/"
net install genderit
genderit_install_wgnd // WGND 2.0 (default)*/

*------------------------------------------------------------------------------------------------------------------------------


*------------------------------------------------------------------------------------------------------------------------------
*1.4)Separando los aplicantes en nuevas columnas de acuerdo con el delimitador
**Unificando nombres de empresas con "Y" para que no se confundan con separador "y" que une nombres de personas naturales
replace Applicants = regexr(Applicants, "Corporación Centro Regional", "Centro Regional")
replace Applicants = regexr(Applicants, "H y ", "H Y ")
replace Applicants = regexr(Applicants, "Terciados y ", "Terciados Y ")
replace Applicants = regexr(Applicants, "Solar y ", "Solar Y ")
replace Applicants = regexr(Applicants, "Producción y ", "Producción Y ")
replace Applicants = regexr(Applicants, "Productora y ", "Productora Y ")
replace Applicants = regexr(Applicants, "Industrial y ", "Industrial Y ")
replace Applicants = regexr(Applicants, "Idustrial y ", "Industrial Y ")
replace Applicants = regexr(Applicants, "Importadora y ", "Importadora Y ")
replace Applicants = regexr(Applicants, "Importaciones y ", "Importadora Y ")
replace Applicants = regexr(Applicants, "materiales y ", "materiales Y ")
replace Applicants = regexr(Applicants, "Ingeniería y ", "Ingeniería Y ")
replace Applicants = regexr(Applicants, "Asesorías y ", "Asesorías Y ")
replace Applicants = regexr(Applicants, "Imprenta y ", "Imprenta Y ")
replace Applicants = regexr(Applicants, "Desarrollo y ", "Desarrollo Y ")
replace Applicants = regexr(Applicants, "Inversiones y ", "Inversiones Y ")
replace Applicants = regexr(Applicants, "Espinoza y Rojas", "Espinoza Y Rojas")
**Creando nueva variable para no afectar la original
g Applicants_=Applicants
**Extraer solo los nombres de inventores
*Reemplazar múltiples veces los paréntesis hasta que todos desaparezcan
forvalues i = 1/130 {
    replace Applicants_= regexr(Applicants_, "\([^)]*\)", "")
    replace Applicants_= trim(Applicants_)  // Eliminar espacios extra después de cada eliminación
}
**Convertiendo separadores ".BR." y ";" en un único separador "|"
replace Applicants_= subinstr(Applicants_, ".BR.", "|", .)
replace Applicants_= subinstr(Applicants_, ";", "|", .)
replace Applicants_= subinstr(Applicants_, " y ", "|", .)
*Reemplazar con "|" posibles separadores dobles causados por la conversión (ejemplo: "||")
replace Applicants_= ustrregexra(Applicants_, "\s*\|\s*\|+\s*", "|")
*Eliminar símbolos o números atípicos si están al inicio o final de la observación
replace Applicants_= regexr(Applicants_, "^[-123:.,)|]+", "")
replace Applicants_= regexr(Applicants_, "[,|]+$", "")
*Eliminar espacios en exceso alrededor de los separadores
replace Applicants_= regexr(Applicants_, "[ ]*\|[ ]*", "|")  
**Estandarizando formato de las observaciones de la variables
replace Applicants_=ustrupper(trim(ustrregexra(ustrnormalize(Applicants_, "nfd"), "\p{Mark}", "" ))) //normalizando nombres en MAYÚSCULAS, sin tíldes, eliminando espacios al inicio y final
*Reemplazar múltiples espacios con un solo espacio
replace Applicants_= ustrregexra(Applicants_, "\s{2,}", " ") 
*Dividir el contenido de la variable Inventors en múltiples columnas (variables) separadas por el delimitador deseado.
split Applicants_, parse("|") gen(App)
*Renombrar variable Applicants_
rename Applicants_ Applicants_Clean

*1.5) Extrayendo países de aplicantes y separándolos por columnas
**Creando una variable vacía para almacenar los países
g Countries_App = ""
**Bucle para extraer todas las ocurrencias de países en paréntesis
gen Applicants_tmp = Applicants  // Copia temporal para no modificar la original
*Extraer todas las ocurrencias de países en paréntesis
forvalues i = 1/130 {  // Ajusta 200 si hay más países por observación
    replace Countries_App = trim(Countries_App + " " + regexs(1)) if regexm(Applicants_tmp, "\(([^)]+)\)")
    replace Applicants_tmp = regexr(Applicants_tmp, "\([^)]*\)", "") if regexm(Applicants_tmp, "\(([^)]+)\)")
}
drop Applicants_tmp
*Dividir el contenido de la variable Countries en múltiples columnas (variables) separadas por el delimitador deseado.
split Countries_App, parse(" ") gen(Country_App) 

*1.6) Generando tipo de aplicante
foreach var in App1 App2 App3 App4 App5 App6 App7 App8 App9 {
g 			Tipo_`var'=1 			if 	strpos(`var', "SOCIEDAD ANONIMA")			| ///
										strpos(`var', "SOCIETE ANONYME") 			| ///
										strpos(`var', "EMPRESA") 					| ///
										strpos(`var', "S.A.")						| ///
										strpos(`var', "S. A.")						| ///
										strpos(`var', "A.S.")						| ///
										regexm(`var', ".* SA$")         			| ///
										regexm(`var', ".* S.A$")         			| ///
										regexm(`var', ".* SAS$")         			| ///
										regexm(`var', ".* A/S$")         			| ///
										regexm(`var', ".* ASA$")         			| ///
										strpos(`var', "LTD.")         				| ///
										regexm(`var', ".* LTD$")         			| ///
										strpos(`var', "LIMITADA.")       			| ///
										strpos(`var', "LIMITADA")       			| ///
										strpos(`var', "LTDA.")         				| ///
										regexm(`var', ".* LTDA$")        			| ///
										strpos(`var', "LIMITED")         			| ///
										strpos(`var', "SPA.")         				| ///
										strpos(`var', "S.P.A.")         			| ///
										strpos(`var', "SPA")         				| ///
										strpos(`var', "INC.")         				| ///
										regexm(`var', ".* INC$")         			| ///
										strpos(`var', "E.I.R.L.")        			| ///
										strpos(`var', "E.I.R.L")        			| ///
										regexm(`var', ".* EIRL$")        			| ///
										regexm(`var', ".* EIRL.$")       			| ///
										strpos(`var', "S.L.")         				| ///
										strpos(`var', "LLC")         				| ///
										strpos(`var', "GRUPO")         				| ///
										strpos(`var', "GROUP")         				| ///
										strpos(`var', "COMPAÑIA")        			| ///
										strpos(`var', "COMPANIA")        			| ///
										strpos(`var', "COMPANY")         			| ///
										strpos(`var', "COMPAGNIE")       			| ///
										strpos(`var', "ENAMI")         				| ///
										strpos(`var', "GMBH")         				| ///
										strpos(`var', "CORPORATION")     			| ///
										strpos(`var', "CORPORATED")     			| ///
										regexm(`var', ".* CORP.$")       			| ///
										regexm(`var', ".* CORP$")       			| ///
										regexm(`var', ".* COOP.$")       			| ///
										regexm(`var', ".* COOP$")       			| ///
										strpos(`var', "S.P.A")     					| ///
										strpos(`var', "S.P.A.")     				| ///
										regexm(`var', ".* SPA$")         			| ///
										regexm(`var', ".* AB$")         			| ///
										regexm(`var', ".* SE$")         			| ///
										strpos(`var', " AG")         				| ///
										regexm(`var', ".* B.V.$")        			| ///
										regexm(`var', ".* BV$")        				| ///
										regexm(`var', ".* N.V.$")        			| ///
										regexm(`var', ".* AS$")         			| ///
										regexm(`var', ".* SARL$")        			| ///
										regexm(`var', ".* OV$")        				| ///
										regexm(`var', ".* OY$")        				| ///
										regexm(`var', ".* KG$")        				| ///
										regexm(`var', ".* PLC$")        			| ///
										regexm(`var', ".* UC.$")        			| ///
										regexm(`var', ".* CO.$")        			| ///
										strpos(`var', "S.R.L.")     				| ///
										regexm(`var', ".* SRL$")        			| ///
										strpos(`var', "E.V.")     					| ///
										regexm(`var', ".* SPRL$")        			| ///
										regexm(`var', ".* SPRIL$")       			| ///
										strpos(`var', "CLEXTRAL")        			| /// 
										strpos(`var', "VIRBAC")        				| /// 
										strpos(`var', "BAYER")        				| /// 
										strpos(`var', "MINERA LOS PELAMBRES")       | /// 
										strpos(`var', "MAC KINNON Y ASOCIADOS")     | /// 
										strpos(`var', "EMERSON ELECTRIC")        	| /// 
										strpos(`var', "INMOBILIARIA E INVERSIONES") | /// 
										strpos(`var', "SARGENT & KRAHN") 			| /// 
										strpos(`var', "CELLS FOR CELLS") 			| /// 
										strpos(`var', "BARROS & PFENNIGER") 		| ///
										strpos(`var', "FABRICAS Y MAESTRANZAS") 	| ///
										strpos(`var', "BLANCO PUBLICIDAD") 			| ///
										strpos(`var', "SOLUCIONES INTEGRALES")	
replace Tipo_`var'=2				if 	strpos(`var', "UNIVERSIDAD")				| ///
										strpos(`var', "UNIVERSITARIO")				| ///
										strpos(`var', "UNIVERSITY")      			| ///
										strpos(`var', "UNIV.")      				| ///
										strpos(`var', "COLLEGE")   	    			| ///
										strpos(`var', "UNIVERSIDADE")    			| ///
										strpos(`var', "UNIVERSITAT")  
replace Tipo_`var'= 3 				if 	strpos(`var', "INVESTIGACIONES") 			| ///
										strpos(`var', "INVESTIGACION")   			| ///
										strpos(`var', "RESEARCH")   				| ///
										strpos(`var', "I+D")   						| ///
										strpos(`var', "CENTRO")         			| ///
										strpos(`var', "CENTER")         			| ///
										strpos(`var', "INSTITUTO")					| ///
										strpos(`var', "INSTITUTE")					| ///
										strpos(`var', " INIA")				
replace Tipo_`var'= 4				if 	strpos(`var', "FUNDACION") 					| ///
										strpos(`var', "ASOCIACION")   				| ///
										strpos(`var', "CAMARA")   					| ///
										strpos(`var', "CORPORACION")         											
replace Tipo_`var'= 5				if 	strpos(`var', "ALCALDIA") 					| ///
										strpos(`var', "SEREMI")   					| ///
										strpos(`var', "MUNICIPALIDAD")   			| ///
										strpos(`var', "GOBIERNO")   				| ///
										strpos(`var', "MUNI")   					| ///
										strpos(`var', "PROVINCIA")   				| ///
										strpos(`var', "PUBLICO") 
replace Tipo_`var'= 6				if 	strpos(`var', "HOSPITAL") 					| ///
										strpos(`var', "CLINICA")   					| ///
										strpos(`var', "CAMARA")  
replace Tipo_`var'= 7				if  Tipo_`var'==. & `var'!=""
*label de tipo de applicación
label values Tipo_`var' Tipo_`var's
label	def	Tipo_`var's 1 "Empresa" 2 "Universidad" 3 "Centro de I+D" 4 "IPFL" 5 "Gobierno" 6 "Hospitales y Clínicas" 7 "Persona Natural",	modify
}

*1.7) Generando y codificación la variable región del aplicante
tab ApplicantRegion

g 		ApplicantRegion_=1  if ApplicantRegion=="Tarapacá"
replace ApplicantRegion_=2  if ApplicantRegion=="Antofagasta"
replace ApplicantRegion_=3  if ApplicantRegion=="Atacama"
replace ApplicantRegion_=4  if ApplicantRegion=="Coquimbo"
replace ApplicantRegion_=5  if ApplicantRegion=="Valparaíso"
replace ApplicantRegion_=6  if ApplicantRegion=="Libertador B. O'Higgins"
replace ApplicantRegion_=7  if ApplicantRegion=="Maule"
replace ApplicantRegion_=8  if ApplicantRegion=="Bío Bío"
replace ApplicantRegion_=9  if ApplicantRegion=="Araucanía"
replace ApplicantRegion_=10 if ApplicantRegion=="de los Lagos"
replace ApplicantRegion_=11 if ApplicantRegion=="Aisén"
replace ApplicantRegion_=12 if ApplicantRegion=="Magallanes y Antártica Chilena"
replace ApplicantRegion_=13 if ApplicantRegion=="Metropolitana de Santiago"
replace ApplicantRegion_=14 if ApplicantRegion=="de los Ríos"
replace ApplicantRegion_=15 if ApplicantRegion=="Arica y Parinacota"
replace ApplicantRegion_=16 if ApplicantRegion=="Ñuble"
replace ApplicantRegion_=17 if ApplicantRegion=="No disponible"

**Generando labels a cada categoría por región
label values ApplicantRegion_ ApplicantRegion_s
label	def	ApplicantRegion_s 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'higgins"  7 "Maule" 8 "Biobío" 9 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "No disponible",	modify
drop ApplicantRegion
rename ApplicantRegion_ ApplicantRegion
*------------------------------------------------------------------------------------------------------------------------------
*1.8) Generando y codificación la variable Tipo_PI: tipo de propiedad intelectual patentada
tab SubtypeName
g 		Tipo_PI=1 if SubtypeName=="Dibujo industrial"|SubtypeName=="Diseño industrial"|SubtypeName=="Certif. depósito dibujo indus"|SubtypeName=="Certif. depósito diseño indus"
replace Tipo_PI=2 if SubtypeName=="Modelo de utilidad"
replace Tipo_PI=3 if SubtypeName=="Modelo de utilidad PCT"
replace Tipo_PI=4 if SubtypeName=="Patente de invención"
replace Tipo_PI=5 if SubtypeName=="Patente de invención PCT"
replace Tipo_PI=6 if SubtypeName=="Patente invención Art 39 Inc.2"
**Generando labels a cada cadegoría por región
label values Tipo_PI Tipo_PIs
label	def	Tipo_PIs 1 "Dibujos o Diseños Industriales" 2 "Modelos de Utilidad" 3 "Modelos de Utilidad PC" 4 "Patentes de Invención" 5 "Patentes de Invención PCT"  6 "Secreto Industrial",	modify
tab Tipo_PI

*1.9) Generando y codificación la variable Estado: estado de la patente y ordenando la base de datos
tab Status
encode Status , generate(Estado) 

*1.10) Generando variable origen de solicitante (residente y no residente)
g 		Origen_App=1 if Country=="CHILE"
replace Origen_App=2 if Origen_App==.
*Generando labels a cada categoría de origen de solicitante
label values Origen_App Origen_Apps
label	def	Origen_Apps 1 "Residentes" 2 "No residentes" ,	modify
tab Origen_App
*
order t_Application ApplicationNumber RegistrationNumber Applicants Representatives Inventors FilingDate PublicationDate RegistrationDate ExpirationDate Title TypeName SubtypeName Status Country ApplicantRegion RepresentativeRegion PCTApplicationDate PCTPublicationDate Priorities IPC LastUpdatedDate Applicants_Clean-App9 Origen_App Countries_App-Tipo_App9 Inventors_Clean-Country_Inv130 Tipo_PI Estado

*1.11) Identificando y eliminando duplicados
duplicates report ApplicationNumber
duplicates tag ApplicationNumber, generate(DupPI) //se genera variable de identificación de duplicados
tab t_Application DupPI //Se identifican duplicados sólo en el año 2020
sort ApplicationNumber
duplicates drop ApplicationNumber, force //Se eliminan duplicatos de número de aplicación quedando 47271 observaciones únicas
drop DupPI
sort t_Application

*1.12) Generando sector tecnologico a partir de IPC (A,B,C,D,E,F,G,H)
/*A - HUMAN NECESSITIES
B - PERFORMING OPERATIONS; TRANSPORTING
C - CHEMISTRY; METALLURGY
D - TEXTILES; PAPER
E - FIXED CONSTRUCTIONS
F - MECHANICAL ENGINEERING; LIGHTING; HEATING; WEAPONS; BLASTING
G - PHYSICS
H - ELECTRICITY*/

*Dividir el contenido de la variable en múltiples columnas (variables) separadas por el delimitador deseado.
split IPC, parse(";") gen(SecTec) //se separa el contenido de la variable IPC y resultan 59 variables
**Extrayendo la primera letra de las 59 variables creadas e identificando la letra más frecuente
*Generar variable que contenga primera letra de las variaales creadas (separadas de IPC)
g 	SecTecfirst=""
forvalues i = 1/59 {
    quietly replace SecTecfirst = SecTecfirst + substr(trim(SecTec`i'), 1, 1) if !missing(SecTec`i')
}
*Crear variables auxiliares para contar frecuencia de letras A-Z
foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
    gen count_`l' = 0
}
*Recorrer cada posición de la cadena y contar letras
forvalues i = 1/59 {
    gen letra`i' = substr(SecTecfirst, `i', 1)
    foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
        replace count_`l' = count_`l' + 1 if letra`i' == "`l'"
    }
}

*Identificar la frecuencia máxima por fila
egen freq_max = rowmax(count_A-count_Z)

* Crear variable que indique la letra con frecuencia máxima
gen Sector_IPC = ""
foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
    replace Sector_IPC = "`l'" if count_`l' == freq_max & Sector_IPC == ""
}
*Codificar y Generar labels a cada cadegoría de Sector_IPC
encode Sector_IPC, generate(SecTec_IPC) 
label values SecTec_IPC SecTec_IPCs
label	def	SecTec_IPCs 1 "A - HUMAN NECESSITIES" 2 "B - PERFORMING OPERATIONS; TRANSPORTING" 3 "C - CHEMISTRY; METALLURGY" 4 "D - TEXTILES; PAPER" 5 "E - FIXED CONSTRUCTIONS"  6 "F - MECHANICAL ENGINEERING; LIGHTING; HEATING; WEAPONS; BLASTING" 7 "G - PHYSICS" 8 "H - ELECTRICITY",	modify
*Eliminar variables no necesarias
drop SecTec1-SecTec59 count_A-Sector_IPC
save "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Solicitadas.dta", replace


clear
set more off
set dp comma
use "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Solicitadas.dta", clear
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Solicitadas.xlsx", sheet("Patentes Solicitadas") firstrow(variables, modify) firstrow(variables) keepcellfmt




********************************************************************
* 2) PATENTES REGISTRADAS
********************************************************************
* 2.1) Importando patentes registradas por año
clear
set more off
set dp comma
tempfile Patentes_Registradas
save `Patentes_Registradas', emptyok
local dir "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes"
local filelist ""2009" "2010" "2011" "2012" "2013" "2014" "2015" "2016" "2017" "2018" "2019" "2020" "2020" "2021" "2022" "2023""
foreach year of local filelist {
clear
import excel using `"`dir'/BD original/02. Registradas/Registers-`year'.xlsx"', sheet("Registers-`year'") firstrow clear // allstring antes de importar los archivos excel revisar uno a uno que el formato de la variable periodo sea fecha o personalizado "yyyy" para que los años en stata correspondan a los de excel
  	tostring RegistrationDate, replace format(%tdDD/NN/CCYY) force //cambiar el "periodo" de numérico a string 
	g t_Grant= year(daily(RegistrationDate, "DMY")) //crear una nueva variable numérica "t" sólo con el año de los datos
	g RegistrationDate_= daily(RegistrationDate, "DMY")
	format RegistrationDate_ %tdDD/NN/CCYY
	drop RegistrationDate
	rename RegistrationDate_ RegistrationDate
	format %15.0g ApplicationNumber
        append using `Patentes_Registradas'
        save `Patentes_Registradas', replace
  }


*------------------------------------------------------------------------------------------------------------------------------
*2.2)Separando los inventores con el delimitador ".BR." en nuevas columnas
**Creando nueva variable para no afectar la original
*drop Inventors_ 
g Inventors_=Inventors
**Extraer solo los nombres de inventores
*Reemplazar múltiples veces los paréntesis hasta que todos desaparezcan
forvalues i = 1/130 {
    replace Inventors_ = regexr(Inventors_, "\([^)]*\)", "")
    replace Inventors_ = trim(Inventors_)  // Eliminar espacios extra después de cada eliminación
}
**Convertiendo separadores ".BR." y ";" en un único separador "|"
replace Inventors_ = subinstr(Inventors_, ".BR.", "|", .)
replace Inventors_ = subinstr(Inventors_, ";", "|", .)
replace Inventors_ = subinstr(Inventors_, "1)", "|", .)
replace Inventors_ = subinstr(Inventors_, "2)", "|", .)
replace Inventors_ = subinstr(Inventors_, "3)", "|", .)
*Reemplazar con "|" posibles separadores dobles causados por la conversión (ejemplo: "||")
replace Inventors_ = ustrregexra(Inventors_, "\s*\|\s*\|+\s*", "|")
*Ajustar casos para que sólo nombres completos estén separados por "|"
replace Inventors_ = regexr(Inventors_, "RITTER\|PLETTENBURG", "RITTER, PLETTENBURG")
*Eliminar símbolos o números atípicos si están al inicio o final de la observación
replace Inventors_ = regexr(Inventors_, "^[-123:.,)|]+", "")
replace Inventors_ = regexr(Inventors_, "[.,|]+$", "")
*Eliminar espacios en exceso alrededor de los separadores
replace Inventors_ = regexr(Inventors_, "[ ]*\|[ ]*", "|")  
**Estandarizando formato de las observaciones de la variables
replace Inventors_=ustrupper(trim(ustrregexra(ustrnormalize(Inventors_, "nfd"), "\p{Mark}", "" ))) //normalizando nombres en MAYÚSCULAS, sin tíldes, eliminando espacios al inicio y final
*Reemplazar múltiples espacios con un solo espacio
replace Inventors_ = ustrregexra(Inventors_, "\s{2,}", " ")
*Dividir el contenido de la variable Inventors en múltiples columnas (variables) separadas por el delimitador deseado.
split Inventors_, parse("|") gen(Inv)
*Renombrar variable inventors_
rename Inventors_ Inventors_Clean

*2.3) Extrayendo nombres de países y separándolos por columnas
**Creando una variable vacía para almacenar los países
g Countries_Inv = ""
**Bucle para extraer todas las ocurrencias de países en paréntesis
gen Inventors_tmp = Inventors  // Copia temporal para no modificar la original
*Extraer todas las ocurrencias de países en paréntesis
forvalues i = 1/130 {  // Ajusta 20 si hay más países por observación
    replace Countries_Inv = trim(Countries_Inv + " " + regexs(1)) if regexm(Inventors_tmp, "\(([^)]+)\)")
    replace Inventors_tmp = regexr(Inventors_tmp, "\([^)]*\)", "") if regexm(Inventors_tmp, "\(([^)]+)\)")
}
drop Inventors_tmp
*Dividir el contenido de la variable Countries en múltiples columnas (variables) separadas por el delimitador deseado.
split Countries_Inv, parse(" ") gen(Country_Inv) 
*------------------------------------------------------------------------------------------------------------------------------


*------------------------------------------------------------------------------------------------------------------------------
*2.4)Separando los aplicantes en nuevas columnas de acuerdo con el delimitador
**Unificando nombres de empresas con "Y" para que no se confundan con separador "y" que une nombres de personas naturales
replace Applicants = regexr(Applicants, "Corporación Centro Regional", "Centro Regional")
replace Applicants = regexr(Applicants, "H y ", "H Y ")
replace Applicants = regexr(Applicants, "Terciados y ", "Terciados Y ")
replace Applicants = regexr(Applicants, "Solar y ", "Solar Y ")
replace Applicants = regexr(Applicants, "Producción y ", "Producción Y ")
replace Applicants = regexr(Applicants, "Productora y ", "Productora Y ")
replace Applicants = regexr(Applicants, "Industrial y ", "Industrial Y ")
replace Applicants = regexr(Applicants, "Idustrial y ", "Industrial Y ")
replace Applicants = regexr(Applicants, "Importadora y ", "Importadora Y ")
replace Applicants = regexr(Applicants, "Importaciones y ", "Importadora Y ")
replace Applicants = regexr(Applicants, "materiales y ", "materiales Y ")
replace Applicants = regexr(Applicants, "Ingeniería y ", "Ingeniería Y ")
replace Applicants = regexr(Applicants, "Asesorías y ", "Asesorías Y ")
replace Applicants = regexr(Applicants, "Imprenta y ", "Imprenta Y ")
replace Applicants = regexr(Applicants, "Desarrollo y ", "Desarrollo Y ")
replace Applicants = regexr(Applicants, "Inversiones y ", "Inversiones Y ")
replace Applicants = regexr(Applicants, "Espinoza y Rojas", "Espinoza Y Rojas")
**Creando nueva variable para no afectar la original
g Applicants_=Applicants
**Extraer solo los nombres de inventores
*Reemplazar múltiples veces los paréntesis hasta que todos desaparezcan
forvalues i = 1/130 {
    replace Applicants_= regexr(Applicants_, "\([^)]*\)", "")
    replace Applicants_= trim(Applicants_)  // Eliminar espacios extra después de cada eliminación
}
**Convertiendo separadores ".BR." y ";" en un único separador "|"
replace Applicants_= subinstr(Applicants_, ".BR.", "|", .)
replace Applicants_= subinstr(Applicants_, ";", "|", .)
replace Applicants_= subinstr(Applicants_, " y ", "|", .)
*Reemplazar con "|" posibles separadores dobles causados por la conversión (ejemplo: "||")
replace Applicants_= ustrregexra(Applicants_, "\s*\|\s*\|+\s*", "|")
*Eliminar símbolos o números atípicos si están al inicio o final de la observación
replace Applicants_= regexr(Applicants_, "^[-123:.,)|]+", "")
replace Applicants_= regexr(Applicants_, "[,|]+$", "")
*Eliminar espacios en exceso alrededor de los separadores
replace Applicants_= regexr(Applicants_, "[ ]*\|[ ]*", "|")  
**Estandarizando formato de las observaciones de la variables
replace Applicants_=ustrupper(trim(ustrregexra(ustrnormalize(Applicants_, "nfd"), "\p{Mark}", "" ))) //normalizando nombres en MAYÚSCULAS, sin tíldes, eliminando espacios al inicio y final
*Reemplazar múltiples espacios con un solo espacio
replace Applicants_= ustrregexra(Applicants_, "\s{2,}", " ") 
*Dividir el contenido de la variable Inventors en múltiples columnas (variables) separadas por el delimitador deseado.
split Applicants_, parse("|") gen(App)
*Renombrar variable Applicants_
rename Applicants_ Applicants_Clean

*2.5) Extrayendo países de aplicantes y separándolos por columnas
**Creando una variable vacía para almacenar los países
g Countries_App = ""
**Bucle para extraer todas las ocurrencias de países en paréntesis
gen Applicants_tmp = Applicants  // Copia temporal para no modificar la original
*Extraer todas las ocurrencias de países en paréntesis
forvalues i = 1/130 {  // Ajusta 200 si hay más países por observación
    replace Countries_App = trim(Countries_App + " " + regexs(1)) if regexm(Applicants_tmp, "\(([^)]+)\)")
    replace Applicants_tmp = regexr(Applicants_tmp, "\([^)]*\)", "") if regexm(Applicants_tmp, "\(([^)]+)\)")
}
drop Applicants_tmp
*Dividir el contenido de la variable Countries en múltiples columnas (variables) separadas por el delimitador deseado.
split Countries_App, parse(" ") gen(Country_App) 

*2.6) Generando tipo de aplicante
foreach var in App1 App2 App3 App4 App5 App6 App7 {
g 			Tipo_`var'=1 			if 	strpos(`var', "SOCIEDAD ANONIMA")			| ///
										strpos(`var', "SOCIETE ANONYME") 			| ///
										strpos(`var', "EMPRESA") 					| ///
										strpos(`var', "S.A.")						| ///
										strpos(`var', "S. A.")						| ///
										strpos(`var', "A.S.")						| ///
										regexm(`var', ".* SA$")         			| ///
										regexm(`var', ".* S.A$")         			| ///
										regexm(`var', ".* SAS$")         			| ///
										regexm(`var', ".* A/S$")         			| ///
										regexm(`var', ".* ASA$")         			| ///
										strpos(`var', "LTD.")         				| ///
										regexm(`var', ".* LTD$")         			| ///
										strpos(`var', "LIMITADA.")       			| ///
										strpos(`var', "LIMITADA")       			| ///
										strpos(`var', "LTDA.")         				| ///
										regexm(`var', ".* LTDA$")        			| ///
										strpos(`var', "LIMITED")         			| ///
										strpos(`var', "SPA.")         				| ///
										strpos(`var', "S.P.A.")         			| ///
										strpos(`var', "SPA")         				| ///
										strpos(`var', "INC.")         				| ///
										regexm(`var', ".* INC$")         			| ///
										strpos(`var', "E.I.R.L.")        			| ///
										strpos(`var', "E.I.R.L")        			| ///
										regexm(`var', ".* EIRL$")        			| ///
										regexm(`var', ".* EIRL.$")       			| ///
										strpos(`var', "S.L.")         				| ///
										strpos(`var', "LLC")         				| ///
										strpos(`var', "GRUPO")         				| ///
										strpos(`var', "GROUP")         				| ///
										strpos(`var', "COMPAÑIA")        			| ///
										strpos(`var', "COMPANIA")        			| ///
										strpos(`var', "COMPANY")         			| ///
										strpos(`var', "COMPAGNIE")       			| ///
										strpos(`var', "ENAMI")         				| ///
										strpos(`var', "GMBH")         				| ///
										strpos(`var', "CORPORATION")     			| ///
										strpos(`var', "CORPORATED")     			| ///
										regexm(`var', ".* CORP.$")       			| ///
										regexm(`var', ".* CORP$")       			| ///
										regexm(`var', ".* COOP.$")       			| ///
										regexm(`var', ".* COOP$")       			| ///
										strpos(`var', "S.P.A")     					| ///
										strpos(`var', "S.P.A.")     				| ///
										regexm(`var', ".* SPA$")         			| ///
										regexm(`var', ".* AB$")         			| ///
										regexm(`var', ".* SE$")         			| ///
										strpos(`var', " AG")         				| ///
										regexm(`var', ".* B.V.$")        			| ///
										regexm(`var', ".* BV$")        				| ///
										regexm(`var', ".* N.V.$")        			| ///
										regexm(`var', ".* AS$")         			| ///
										regexm(`var', ".* SARL$")        			| ///
										regexm(`var', ".* OV$")        				| ///
										regexm(`var', ".* OY$")        				| ///
										regexm(`var', ".* KG$")        				| ///
										regexm(`var', ".* PLC$")        			| ///
										regexm(`var', ".* UC.$")        			| ///
										regexm(`var', ".* CO.$")        			| ///
										strpos(`var', "S.R.L.")     				| ///
										regexm(`var', ".* SRL$")        			| ///
										strpos(`var', "E.V.")     					| ///
										regexm(`var', ".* SPRL$")        			| ///
										regexm(`var', ".* SPRIL$")       			| ///
										strpos(`var', "CLEXTRAL")        			| /// 
										strpos(`var', "VIRBAC")        				| /// 
										strpos(`var', "BAYER")        				| /// 
										strpos(`var', "MINERA LOS PELAMBRES")       | /// 
										strpos(`var', "MAC KINNON Y ASOCIADOS")     | /// 
										strpos(`var', "EMERSON ELECTRIC")        	| /// 
										strpos(`var', "INMOBILIARIA E INVERSIONES") | /// 
										strpos(`var', "SARGENT & KRAHN") 			| /// 
										strpos(`var', "CELLS FOR CELLS") 			| /// 
										strpos(`var', "BARROS & PFENNIGER") 		| ///
										strpos(`var', "FABRICAS Y MAESTRANZAS") 	| ///
										strpos(`var', "BLANCO PUBLICIDAD") 			| ///
										strpos(`var', "SOLUCIONES INTEGRALES")	
replace Tipo_`var'=2				if 	strpos(`var', "UNIVERSIDAD")				| ///
										strpos(`var', "UNIVERSITARIO")				| ///
										strpos(`var', "UNIVERSITY")      			| ///
										strpos(`var', "UNIV.")      				| ///
										strpos(`var', "COLLEGE")   	    			| ///
										strpos(`var', "UNIVERSIDADE")    			| ///
										strpos(`var', "UNIVERSITAT")  
replace Tipo_`var'= 3 				if 	strpos(`var', "INVESTIGACIONES") 			| ///
										strpos(`var', "INVESTIGACION")   			| ///
										strpos(`var', "RESEARCH")   				| ///
										strpos(`var', "I+D")   						| ///
										strpos(`var', "CENTRO")         			| ///
										strpos(`var', "CENTER")         			| ///
										strpos(`var', "INSTITUTO")					| ///
										strpos(`var', "INSTITUTE")					| ///
										strpos(`var', " INIA")				
replace Tipo_`var'= 4				if 	strpos(`var', "FUNDACION") 					| ///
										strpos(`var', "ASOCIACION")   				| ///
										strpos(`var', "CAMARA")   					| ///
										strpos(`var', "CORPORACION")         											
replace Tipo_`var'= 5				if 	strpos(`var', "ALCALDIA") 					| ///
										strpos(`var', "SEREMI")   					| ///
										strpos(`var', "MUNICIPALIDAD")   			| ///
										strpos(`var', "GOBIERNO")   				| ///
										strpos(`var', "MUNI")   					| ///
										strpos(`var', "PROVINCIA")   				| ///
										strpos(`var', "PUBLICO") 
replace Tipo_`var'= 6				if 	strpos(`var', "HOSPITAL") 					| ///
										strpos(`var', "CLINICA")   					| ///
										strpos(`var', "CAMARA")  
replace Tipo_`var'= 7				if  Tipo_`var'==. & `var'!=""
*label de tipo de applicación
label values Tipo_`var' Tipo_`var's
label	def	Tipo_`var's 1 "Empresa" 2 "Universidad" 3 "Centro de I+D" 4 "IPFL" 5 "Gobierno" 6 "Hospitales y Clínicas" 7 "Persona Natural",	modify
}

*2.7) Generando y codificación la variable región del aplicante
tab ApplicantRegion
g 		ApplicantRegion_=1  if ApplicantRegion=="Tarapacá"
replace ApplicantRegion_=2  if ApplicantRegion=="Antofagasta"
replace ApplicantRegion_=3  if ApplicantRegion=="Atacama"
replace ApplicantRegion_=4  if ApplicantRegion=="Coquimbo"
replace ApplicantRegion_=5  if ApplicantRegion=="Valparaíso"
replace ApplicantRegion_=6  if ApplicantRegion=="Libertador B. O'Higgins"
replace ApplicantRegion_=7  if ApplicantRegion=="Maule"
replace ApplicantRegion_=8  if ApplicantRegion=="Bío Bío"
replace ApplicantRegion_=9  if ApplicantRegion=="Araucanía"
replace ApplicantRegion_=10 if ApplicantRegion=="de los Lagos"
replace ApplicantRegion_=11 if ApplicantRegion=="Aisén"
replace ApplicantRegion_=12 if ApplicantRegion=="Magallanes y Antártica Chilena"
replace ApplicantRegion_=13 if ApplicantRegion=="Metropolitana de Santiago"
replace ApplicantRegion_=14 if ApplicantRegion=="de los Ríos"
replace ApplicantRegion_=15 if ApplicantRegion=="Arica y Parinacota"
replace ApplicantRegion_=16 if ApplicantRegion=="Ñuble"
replace ApplicantRegion_=17 if ApplicantRegion=="No disponible"

**Generando labels a cada categoría por región
label values ApplicantRegion_ ApplicantRegion_s
label	def	ApplicantRegion_s 1 "Tarapacá" 2 "Antofagasta" 3 "Atacama" 4 "Coquimbo" 5 "Valparaíso" 6 "O'higgins"  7 "Maule" 8 "Biobío" 9 "La Araucanía" 10 "Los Lagos" 11 "Aysen" 12 "Magallanes" 13 "Metropolitana" 14 "Los Ríos"15 "Arica y Parinacota" 16 "Ñuble" 17 "No disponible",	modify
drop ApplicantRegion
rename ApplicantRegion_ ApplicantRegion
*------------------------------------------------------------------------------------------------------------------------------


*2.8) Generando y codificación la variable Tipo_PI: tipo de propiedad intelectual patentada
tab SubtypeName
g 		Tipo_PI=1 if SubtypeName=="Dibujo industrial"|SubtypeName=="Diseño industrial"
replace Tipo_PI=2 if SubtypeName=="Modelo de utilidad"
replace Tipo_PI=3 if SubtypeName=="Modelo de utilidad PCT"
replace Tipo_PI=4 if SubtypeName=="Patente de invención"
replace Tipo_PI=5 if SubtypeName=="Patente de invención PCT"
replace Tipo_PI=6 if SubtypeName=="Patente invención Art 39 Inc.2"
**Generando labels a cada cadegoría por región
label values Tipo_PI Tipo_PIs
label	def	Tipo_PIs 1 "Dibujos o Diseños Industriales" 2 "Modelos de utilidad" 3 "Modelos de utilidad PC" 4 "Patentes de Invención" 5 "Patentes de Invención PCT"  6 "Secreto Industrial",	modify
tab Tipo_PI

*2.9) Generando y codificación la variable Estado: estado de la patente y ordenando la base de datos
tab Status
encode Status , generate(Estado) 

*2.10) Generando variable origen de solicitante (residente y no residente)
g 		Origen_App=1 if Country=="CHILE"
replace Origen_App=2 if Origen_App==.
*Generando labels a cada categoría de origen de solicitante
label values Origen_App Origen_Apps
label	def	Origen_Apps 1 "Residentes" 2 "No residentes" ,	modify
tab Origen_App
*
order t_Grant ApplicationNumber RegistrationNumber Applicants Representatives Inventors FilingDate PublicationDate ExpirationDate Title TypeName SubtypeName Status Country ApplicantRegion RepresentativeRegion PCTApplicationDate PCTPublicationDate Priorities IPC LastUpdatedDate RegistrationDate Applicants_Clean-App7 Origen_App Countries_App-Tipo_App7 Inventors_Clean-Country_Inv130 Tipo_PI Estado

*2.11) Identificando y eliminando duplicados
duplicates report ApplicationNumber RegistrationNumber
duplicates tag ApplicationNumber RegistrationNumber, generate(DupPI) //se genera variable de identificación de duplicados por número de solicitud y de registro
duplicates tag, generate(Dup) // Verificando que duplicados en toda la base de datos coincidan con duplicados por número de solicitud y de registro
tab t_Grant DupPI //Se identifican duplicados sólo en el año 2020
tab t_Grant Estado if DupPI==1 //Se identifican duplicados por estado de la petente (Anulado, En trámite y Registrado)
sort ApplicationNumber RegistrationNumber
duplicates drop ApplicationNumber RegistrationNumber, force //Se eliminan duplicatos de número de aplicación quedando 30124 observaciones únicas
drop DupPI Dup
sort t_Grant

*2.12) Generando sector tecnologico a partir de IPC (A,B,C,D,E,F,G,H)
/*A - HUMAN NECESSITIES
B - PERFORMING OPERATIONS; TRANSPORTING
C - CHEMISTRY; METALLURGY
D - TEXTILES; PAPER
E - FIXED CONSTRUCTIONS
F - MECHANICAL ENGINEERING; LIGHTING; HEATING; WEAPONS; BLASTING
G - PHYSICS
H - ELECTRICITY*/

*Dividir el contenido de la variable en múltiples columnas (variables) separadas por el delimitador deseado.
split IPC, parse(";") gen(SecTec) //se separa el contenido de la variable IPC y resultan 41 variables
**Extrayendo la primera letra de las 59 variables creadas e identificando la letra más frecuente
*Generar variable que contenga primera letra de las variaales creadas (separadas de IPC)
g 	SecTecfirst=""
forvalues i = 1/41 {
    quietly replace SecTecfirst = SecTecfirst + substr(trim(SecTec`i'), 1, 1) if !missing(SecTec`i')
}
*Crear variables auxiliares para contar frecuencia de letras A-Z
foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
    gen count_`l' = 0
}
*Recorrer cada posición de la cadena y contar letras
forvalues i = 1/41 {
    gen letra`i' = substr(SecTecfirst, `i', 1)
    foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
        replace count_`l' = count_`l' + 1 if letra`i' == "`l'"
    }
}

*Identificar la frecuencia máxima por fila
egen freq_max = rowmax(count_A-count_Z)

* Crear variable que indique la letra con frecuencia máxima
gen Sector_IPC = ""
foreach l in A B C D E F G H I J K L M N O P Q R S T U V W X Y Z {
    replace Sector_IPC = "`l'" if count_`l' == freq_max & Sector_IPC == ""
}
*Codificar y Generar labels a cada cadegoría de Sector_IPC
encode Sector_IPC, generate(SecTec_IPC) 
label values SecTec_IPC SecTec_IPCs
label	def	SecTec_IPCs 1 "A - HUMAN NECESSITIES" 2 "B - PERFORMING OPERATIONS; TRANSPORTING" 3 "C - CHEMISTRY; METALLURGY" 4 "D - TEXTILES; PAPER" 5 "E - FIXED CONSTRUCTIONS"  6 "F - MECHANICAL ENGINEERING; LIGHTING; HEATING; WEAPONS; BLASTING" 7 "G - PHYSICS" 8 "H - ELECTRICITY",	modify
*Eliminar variables no necesarias
drop SecTec1-SecTec41 count_A-Sector_IPC
save "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Registradas.dta", replace

clear
set more off
set dp comma
use "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Registradas.dta", clear
export excel using "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Registradas.xlsx", sheet("Patentes Registradas") firstrow(variables, modify) firstrow(variables) keepcellfmt



********************************************************************
* 3) AGREGANDO GÉNERO A BBDD PATENTES 
********************************************************************
*3.1) PATENTES SOLICITADAS
*** Importando base de género de inventores
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada"
import excel "patentes_solicit_master_r1.xlsx", sheet("Datos") firstrow clear
** Identificar y eliminar duplicados
duplicates report ApplicationNumber
duplicates tag ApplicationNumber, generate(DupPI) //se genera variable de identificación de duplicados
tab t_Application DupPI //Se identifican duplicados sólo en el año 2020
format %15.0g ApplicationNumber
sort ApplicationNumber
duplicates drop ApplicationNumber, force //Se eliminan duplicatos de número de aplicación quedando 5957 observaciones únicas
describe ApplicantRegion Inv1 -Sex130 //Se identifica el formato de las variables de interés
drop DupPI ApplicantRegion //se eliminan variable con diferente formato que generan problemas en el cruce de bases
sort t_Application ApplicationNumber
save "Patentes Solicitadas_GeneroInventors.dta", replace

clear
set more off
set dp comma
use "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Solicitadas_GeneroInventors.dta", clear



***Cruzando base de género con base completa de patentes
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada"
use "Patentes Solicitadas.dta", clear
** Comprobar si existen duplicados
duplicates report ApplicationNumber
sort t_Application ApplicationNumber
** Merge de base patentes solicitadas
merge 1:1 t_Application ApplicationNumber using "Patentes Solicitadas_GeneroInventors.dta", force
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                        41.314
        from master                    41.314  (_merge==1)
        from using                          0  (_merge==2)

    Matched                             5.957  (_merge==3)
    -----------------------------------------
*/
drop _merge
** Eliminar observaciones sin región de aplicación
tab ApplicantRegion
drop if ApplicantRegion==17 //se elimina categoría de región: "No disponible"
** ordenar variables
order Tipo_PI Estado SecTecfirst SecTec_IPC, last
save "Patentes Solicitadas_Genero_Regional.dta", replace

*3.2) PATENTES REGISTRADAS
***Importando base de género de inventores
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada"
import excel "patentes_regist_master_r1.xlsx", sheet("Datos") firstrow clear
** Renombrando var t_Application por t_Grant
rename t_Application t_Grant
** Identificar y eliminar duplicados
duplicates report ApplicationNumber
duplicates tag ApplicationNumber, generate(DupPI) //se genera variable de identificación de duplicados
tab t_Grant DupPI //Se identifican duplicados sólo en el año 2020
format %15.0g ApplicationNumber
sort ApplicationNumber
duplicates drop ApplicationNumber, force //Se eliminan duplicatos de número de aplicación quedando 3643 observaciones únicas
describe ApplicantRegion Inv1 -Sex130 //Se identifica el formato de las variables de interés
drop DupPI ApplicantRegion //se eliminan variable con diferente formato que generan problemas en el cruce de bases
sort t_Grant ApplicationNumber
save "Patentes Registradas_GeneroInventors.dta", replace

clear
set more off
set dp comma
use "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada\Patentes Registradas_GeneroInventors.dta", clear

***Cruzando base de género con base completa de patentes
clear
set more off
set dp comma
cd "D:\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Patentes\BD procesada"
use "Patentes Registradas.dta", clear
** Comprobar si existen duplicados
duplicates report t_Grant ApplicationNumber
sort t_Grant ApplicationNumber
** Merge de base patentes solicitadas
merge 1:1 t_Grant ApplicationNumber using "Patentes Registradas_GeneroInventors.dta", force
/*
    Result                      Number of obs
    -----------------------------------------
    Not matched                        26.481
        from master                    26.481  (_merge==1)
        from using                          0  (_merge==2)

    Matched                             3.643  (_merge==3)
    -----------------------------------------
*/
drop _merge
** Eliminar observaciones sin región de aplicación
tab ApplicantRegion
drop if ApplicantRegion==17 //se elimina categoría de región: "No disponible"
** ordenar variables
order Tipo_PI Estado SecTecfirst SecTec_IPC, last
save "Patentes Registradas_Genero_Regional.dta", replace
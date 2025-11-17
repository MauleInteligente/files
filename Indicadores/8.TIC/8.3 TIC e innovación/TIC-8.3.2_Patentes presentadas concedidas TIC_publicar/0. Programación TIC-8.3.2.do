*######################################################################################################
* Patentes de invención SOLICITADAS en TIC (G16 CLASIFICACIÓN IPC WIPO)
*######################################################################################################

clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta"
set more off
set dp comma

* Generar una variable que indique que una patente está relacionada con TIC
* Vamos a buscar "G16" en la clasificación del IPC de la base de datos de patentes (variable IPC)
* G16: INFORMATION AND COMMUNICATION TECHNOLOGY [ICT] SPECIALLY ADAPTED FOR SPECIFIC APPLICATION FIELDS [2018.01]

* Buscar patentes en TIC
gen patente_TIC=0
replace patente_TIC = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G16") > 0


*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)

preserve
* mantener solo las patentes relacionadas a TIC
keep if patente_TIC==1
*Aplicando collapse por región, año
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Application ApplicantRegion)

*Eliminando años fuera del rango de interés
drop if t_Application<2013

*Mostrar resultados
browse
restore

*######################################################################################################
* Patentes de invención SOLICITADAS relacionadas con TIC (G16 + G06 CLASIFICACIÓN IPC WIPO)
*######################################################################################################

clear
use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Solicitadas_Genero_Regional.dta"
set more off
set dp comma

* Generar una variable que indique que una patente está relacionada con TIC
* Vamos a buscar "G16" en la clasificación del IPC de la base de datos de patentes (variable IPC)
* G16: INFORMATION AND COMMUNICATION TECHNOLOGY [ICT] SPECIALLY ADAPTED FOR SPECIFIC APPLICATION FIELDS [2018.01]
* G06: COMPUTING; CALCULATING OR COUNTING 

* Buscar patentes relacionadas con TIC
gen patente_TIC2=0
replace patente_TIC2 = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G16") > 0
replace patente_TIC2 = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G06") > 0

*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)

preserve
* mantener solo las patentes relacionadas a TIC
keep if patente_TIC2==1
*Aplicando collapse por región, año
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Application ApplicantRegion)

*Eliminando años fuera del rango de interés
drop if t_Application<2013

*Mostrar resultados
browse
restore


*######################################################################################################
* Patentes de invención REGISTRADAS en TIC (G16 CLASIFICACIÓN IPC WIPO)
*######################################################################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Registradas_Genero_Regional.dta"
set more off
set dp comma

* Generar una variable que indique que una patente está relacionada con TIC
* Vamos a buscar "G16" en la clasificación del IPC de la base de datos de patentes (variable IPC)
* G16: INFORMATION AND COMMUNICATION TECHNOLOGY [ICT] SPECIALLY ADAPTED FOR SPECIFIC APPLICATION FIELDS [2018.01]

* Buscar patentes en TIC
gen patente_TIC=0
replace patente_TIC = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G16") > 0


*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)

preserve
* mantener solo las patentes relacionadas a TIC
keep if patente_TIC==1
*Aplicando collapse por región, año
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Grant ApplicantRegion)

*Eliminando años fuera del rango de interés
drop if t_Grant<2013

*Mostrar resultados
browse
restore

*######################################################################################################
* Patentes de invención REGISTRADAS relacionadas con TIC (G16 + G06 CLASIFICACIÓN IPC WIPO)
*######################################################################################################

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD26_Registros Propiedad Intelectual\BD26-1_Propiedad industrial\BD procesada\Patentes Registradas_Genero_Regional.dta"

set more off
set dp comma

* Generar una variable que indique que una patente está relacionada con TIC
* Vamos a buscar "G16" en la clasificación del IPC de la base de datos de patentes (variable IPC)
* G16: INFORMATION AND COMMUNICATION TECHNOLOGY [ICT] SPECIALLY ADAPTED FOR SPECIFIC APPLICATION FIELDS [2018.01]
* G06: COMPUTING; CALCULATING OR COUNTING 

* Buscar patentes relacionadas con TIC
gen patente_TIC2=0
replace patente_TIC2 = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G16") > 0
replace patente_TIC2 = 1 if (Tipo_PI == 4 | Tipo_PI == 5) & strpos(IPC, "G06") > 0

*Generando la variable de identificación de patentes de invención vía nacional, patentes de invención vía PCT y patentes de invención total
g Patentes_Invencion_Nal=(Tipo_PI==4)
g Patentes_Invencion_PCT=(Tipo_PI==5)
g Patentes_Invencion_Total=(Tipo_PI==4|Tipo_PI==5)

preserve
* mantener solo las patentes relacionadas a TIC
keep if patente_TIC2==1
*Aplicando collapse por región, año
collapse (sum) Patentes_Invencion_Nal Patentes_Invencion_PCT Patentes_Invencion_Total, by (t_Grant ApplicantRegion)

*Eliminando años fuera del rango de interés
drop if t_Grant<2013

*Mostrar resultados
browse
restore

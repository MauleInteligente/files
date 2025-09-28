*******************************************************************************************
* Puntuación alcanzada por las universidades regionales en el Ranking QS
*******************************************************************************************

use "C:\Users\jacqu\Dropbox\Espacio familiar (1)\Maule inteligente\4.2 Documentación de bases de datos\BD19_QS World University Rankings\bd19.dta"

*******************************************************************************************
* Puntuación alcanzada por las universidades regionales en el Ranking QS
*******************************************************************************************

preserve
* Crear un promedio de los puntajes de los item obtenidos por las regiones agrupados por región y año
collapse (mean) academicreputationscore employerreputationscore facultystudentscore citationsperfacultyscore internationalfacultyscore internationalstudentsscore, by(region year)
browse
restore

*******************************************************************************************
* Puntuación alcanzada por la Universidad de Talca en Ranking QS
*******************************************************************************************

preserve
keep if institutionname == "Universidad de Talca"
* Crear un promedio de los puntajes de los item obtenidos por la universidad agrupados por año
collapse (mean) academicreputationscore employerreputationscore facultystudentscore citationsperfacultyscore internationalfacultyscore internationalstudentsscore, by(year)
browse
restore
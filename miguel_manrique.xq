

(: Consulta 1
   Empleados con dep y ubicacion :)

let $hr := doc("/db/hr/hr_data.xml")/HR

for $emp in $hr/EMPLOYEES/EMPLOYEE
  let $dept := $hr/DEPARTMENTS/DEPARTMENT[DEPARTMENT_ID = $emp/DEPARTMENT_ID]
  let $loc  := $hr/LOCATIONS/LOCATION[LOCATION_ID = $dept/LOCATION_ID]
return
  <RESULTADO_CONSULTA_1>
    <EMPLEADO_ID>{ $emp/EMPLOYEE_ID/text() }</EMPLEADO_ID>
    <NOMBRE>{ concat($emp/FIRST_NAME, " ", $emp/LAST_NAME) }</NOMBRE>
    <EMAIL>{ $emp/EMAIL/text() }</EMAIL>
    <SALARIO>{ $emp/SALARY/text() }</SALARIO>
    <FECHA_INGRESO>{ $emp/HIRE_DATE/text() }</FECHA_INGRESO>
    <DEPARTAMENTO>{ $dept/DEPARTMENT_NAME/text() }</DEPARTAMENTO>
    <CIUDAD>{ $loc/CITY/text() }</CIUDAD>
    <PAIS_ID>{ $loc/COUNTRY_ID/text() }</PAIS_ID>
  </RESULTADO_CONSULTA_1>


(: Consulta 2 
   His laboral de empleados :)

let $hr := doc("/db/hr/hr_data.xml")/HR

for $hist in $hr/JOB_HISTORY/JOB_RECORD
  let $emp  := $hr/EMPLOYEES/EMPLOYEE[EMPLOYEE_ID = $hist/EMPLOYEE_ID]
  let $job  := $hr/JOBS/JOB[JOB_ID = $hist/JOB_ID]
  let $dept := $hr/DEPARTMENTS/DEPARTMENT[DEPARTMENT_ID = $hist/DEPARTMENT_ID]
order by $hist/EMPLOYEE_ID, $hist/START_DATE
return
  <RESULTADO_CONSULTA_2>
    <EMPLEADO_ID>{ $hist/EMPLOYEE_ID/text() }</EMPLEADO_ID>
    <NOMBRE>{ concat($emp/FIRST_NAME, " ", $emp/LAST_NAME) }</NOMBRE>
    <CARGO>{ $job/JOB_TITLE/text() }</CARGO>
    <SALARIO_MIN>{ $job/MIN_SALARY/text() }</SALARIO_MIN>
    <SALARIO_MAX>{ $job/MAX_SALARY/text() }</SALARIO_MAX>
    <DEPARTAMENTO>{ $dept/DEPARTMENT_NAME/text() }</DEPARTAMENTO>
    <FECHA_INICIO>{ $hist/START_DATE/text() }</FECHA_INICIO>
    <FECHA_FIN>{ $hist/END_DATE/text() }</FECHA_FIN>
  </RESULTADO_CONSULTA_2>

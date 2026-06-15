(: 
  Consulta 1 - Tickets con clientes enfadados
  
  La consulta que hemos hecho selecciona todos los tickets de la base de datos marcados como enfadados = si y devuelve el correo del cliente
  de cada uno de ellos.
  
  - collection('Data') abre la base
  - /ticket[@cliente_enfadado='si'] filtra los tickets con el atributo 'si'
  - /cliente/correo/text() saca el correo sin etiquetas
:)

(: collection('Data')/ticket[@cliente_enfadado='si']/cliente/correo/text() :)

(: 
  Consulta 2 - Informe de tickets que incumplieron el SLA
  
  Aqui uso una expresion FLWOR (for, order by, return) porque 
  necesito ordenar los resultados, y eso con XPath solo no se puede.
  
  - El "for" recorre todos los tickets que tienen la etiqueta 
    <alerta_sla>, o sea, los que se cerraron tarde. Cada ticket 
    lo guardo en la variable $t
  - El "order by" los ordena por los dias de retraso de mayor a 
    menor (descending). Uso xs:integer para que los trate como 
    numeros y no como texto, si no el 10 saldria antes que el 9
  - El "return" crea un XML nuevo con solo lo que me piden: el id 
    del ticket, el operador y los dias. Uso data() para sacar solo 
    el valor sin las etiquetas
:)

(: for $t in collection('Data')/ticket[alerta_sla] 
order by xs:integer($t/alerta_sla/@dias_retraso) 
descending return <retraso_ticket id="{data($t/@id)}"> 
<operador>{data($t/operador/nombre)}</operador> 
<dias>{data($t/alerta_sla/@dias_retraso)}</dias> 
</retraso_ticket> :)

(: 
  Consulta 4 - Estadisticas: cuantos tickets hay de cada categoria Uso la funcion count() para contar. 
  
  Dentro lo ponemos un filtro con corchetes [categoria='Hardware'] para que cuente solo los tickets de esa categoria. 
  Hacemos lo mismo con Software. Lo metemos todo en un XML nuevo <estadisticas> para que se vea ordenado y limpio. 
:)

(: <estadisticas> 
  <hardware>{count(collection('Data')/ticket[categoria='Hardware'])}</hardware> 
  <software>{count(collection('Data')/ticket[categoria='Software'])}</software> 
 </estadisticas> :) 
 
(:
 IMPORTANTE: Esta consulta la cambiamos porque nos dijistes en clase que, como nos despistamos y era muy complejo volver a reescribirlo todo,
 nos dijiste que podiamos filtrar por otro atributo
 
 Consulta 5 - Mensajes enviados por operadores
 
  - collection('Data')/ticket → todos los tickets de la base.
  - [historial/mensaje[@autor='operador']] → filtro: quédate solo con los tickets que dentro de su historial tengan algún mensaje cuyo autor sea "operador".
  - /titulo/text() → de esos, dame el título limpio.
:)
 
 collection('Data')/ticket[historial/mensaje[@autor='operador']]/titulo/text()

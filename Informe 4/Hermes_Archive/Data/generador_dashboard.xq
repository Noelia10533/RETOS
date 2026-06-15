declare option output:method "html";
declare option output:html-version "5.0";

<html>
  <head>
    <meta charset="UTF-8"/>
    <title>Dashboard Hermes IT - Helpdesk</title>
    <style>
      body {{
        font-family: 'Segoe UI', sans-serif;
        background: #eef2f5;
        padding: 25px;
        margin: 0;
      }}
      h1 {{ color: #2c3e50; }}
      .grid-container {{
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 20px;
      }}
      .card {{
        background: white;
        border-radius: 10px;
        padding: 18px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.12);
        border-left: 6px solid #95a5a6;
      }}
      .card h3 {{ margin: 0 0 10px 0; color: #34495e; }}
      .card p {{ margin: 4px 0; font-size: 0.9em; color: #555; }}
      .op-tag {{
        display: inline-block;
        padding: 2px 8px;
        border-radius: 4px;
        background: #34495e;
        color: white;
        font-size: 0.8em;
      }}
      .alerta {{ font-size: 1.6em; vertical-align: middle; }}
      .sla {{
        background: #fdecea;
        color: #c0392b;
        padding: 8px;
        border-radius: 5px;
        margin-top: 12px;
        font-weight: bold;
        font-size: 0.85em;
      }}
    </style>
  </head>
  <body>
    <h1>Tickets Archivados - Hermes IT</h1>
    <div class="grid-container">
    {
      for $t in collection('Data')/ticket
      let $op := data($t/operador/nombre)
      let $color := 
        if ($op = 'Brígida') then '#e74c3c'
        else if ($op = 'Paola') then '#3498db'
        else if ($op = 'Santos') then '#27ae60'
        else if ($op = 'Leandra') then '#9b59b6'
        else '#95a5a6'
      order by $t/fecha_hora_inicial descending
      return
        <div class="card" style="border-left: 6px solid {$color};">
          <h3>Ticket #{data($t/@id)}</h3>
          <p><b>{data($t/titulo)}</b></p>
          <p><b>Categoria:</b> {data($t/categoria)}</p>
          <p><b>Inicio:</b> {data($t/fecha_hora_inicial)}</p>
          <p><b>Fin:</b> {data($t/fecha_hora_final)}</p>
          <p><b>Cliente:</b> {data($t/cliente/nombre)} {data($t/cliente/apellido1)}
            {if ($t/@cliente_enfadado = 'si')
             then <span class="alerta">⚠️</span>
             else ()}
          </p>
          <p><b>Operador:</b> <span class="op-tag">{$op}</span></p>
          {if ($t/alerta_sla)
           then <div class="sla">⏰ Retraso SLA: {data($t/alerta_sla/@dias_retraso)} dias</div>
           else ()}
        </div>
    }
    </div>
  </body>
</html>

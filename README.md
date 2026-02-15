# pixelfive-scoreboard

pixelfive-scoreboard is een custom scoreboard voor FiveM servers met ESX.  
Het script gebruikt een eigen UI met HTML, CSS en JS en wordt volledig met de client.lua en de server.lua aangestuurd.  

## Features

- Toon realtime aantal spelers online
- Toon realtime aantal spelers per job: politie, ambulance, mechanic
- Custom NUI interface met eigen HTML/CSS/JS
- Volledig uitbreidbaar voor extra jobs of info
- ESX-Legacy compatible
- Klaar voor gebruik

## Installatie

1. Plaats de map `pixelfive-scoreboard` in je `resources` folder  
2. Voeg toe aan `server.cfg`:
   ```text
   ensure pixelfive-scoreboard

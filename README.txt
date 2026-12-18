Relay server (rostam online matches)

Render (free Web Service):
1. Push this folder to a GitHub repository.
2. In Render: New > Web Service > choose the repository > Runtime: Docker.
3. Plan: Free. Render sets the PORT variable; the relay uses it.
4. The address will be like https://<name>.onrender.com . In the game, use wss://<name>.onrender.com
   (set RELAY_URL in select.gd to that address).

Note: the free plan sleeps after inactivity; the first connection can take about a minute.

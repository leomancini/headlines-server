# Headlines Server

NYT homepage headlines as JSON, used by [headlines.leo.gd](https://headlines.leo.gd).

https://headlines-server.noshado.ws/nytimes/homepage

## How it works

There is no server process. Cron runs `update.sh` every 10 minutes, `update.js` saves the headlines to `public/nytimes/homepage.json`, and Apache serves that file. If a fetch fails, the last good headlines stay up.

```
*/10 * * * * /home/leo/services/headlines-server/update.sh > /home/leo/services/headlines-server/update.log 2>&1
```

It was an Express server on port 3110 until December 2026.

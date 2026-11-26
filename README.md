# Dierennetwerk

Prototype van Dierennetwerk, het registratiesysteem voor dierenambulances (opvolger van DAS).

> **Let op:** dit is een prototype met fictieve gegevens. Inloggen is een demo zonder echte beveiliging,
> en alle gegevens staan alleen in de browser van de bezoeker. Zet hier nooit echte meldingen of persoonsgegevens in.

## Demo-accounts

Wachtwoord voor alle accounts: `demo`

| Account | Rol |
|---|---|
| mandy@waterland.demo | Coördinator, Dierenambulance Waterland |
| eva@waterland.demo | Centralist |
| joost@waterland.demo | Chauffeur |
| gemeente@purmerend.demo | Gemeente-inzage |
| coordinator@zaan.demo | Coördinator, demo-ambulance Zaan |

## Opbouw

```
public/index.html   de hele app in één bestand
public/robots.txt   houdt zoekmachines weg zolang het een prototype is
Caddyfile           webserver-instellingen
Dockerfile          bouwt de container voor Railway
```

## Online zetten via Railway

1. Railway: **New Project → Deploy from GitHub repo** en kies deze repository.
   Railway herkent de `Dockerfile` en bouwt de site vanzelf.
2. **Settings → Networking → Generate Domain** voor een tijdelijke railway.app-link om te testen.
3. **Settings → Networking → Custom Domain**: vul `www.dierennetwerk.nl` in.
   Railway geeft een CNAME-record. Zet dat bij je domeinregistrar voor `www`.
4. Stel bij de registrar een doorverwijzing in van `dierennetwerk.nl` naar `https://www.dierennetwerk.nl`.
5. Elke push naar `main` zet automatisch een nieuwe versie online.

Een eigen domein vraagt minimaal het Hobby-plan van Railway.

## Lokaal draaien

```
docker build -t dierennetwerk .
docker run -p 8080:8080 dierennetwerk
```

Daarna openen op http://localhost:8080. Of open `public/index.html` direct in de browser.

# Registre de canvis

Tots els canvis rellevants d'aquest projecte es documenten en aquest fitxer.

El format segueix [Keep a Changelog](https://keepachangelog.com/ca/1.1.0/)
i el projecte fa servir [versionat semàntic](https://semver.org/lang/ca/).

## [Sense publicar]

## [0.3.0] - 2026-12-01

### Afegit
- Landing dels cursos d'espanyol a Barcelona
  (`spanish-courses-in-barcelona.html`, URL neta
  `/spanish-courses-in-barcelona/`), basada en la de Study Abroad: hero amb la
  imatge `cconv.jpg`, tres programes (cursos generals d'espanyol, preparació
  universitària CAU i BCE, programes a mida) amb enllaços a UAB Idiomes,
  beneficis, serveis, camí a Barcelona, testimonis, contacte (camp
  ocult `estudi` = «idiomes») i preguntes freqüents.
  Tot el contingut és provisional.
- Carpeta `deploy/` amb la configuració del servidor: regles de Caddy
  equivalents al `.htaccess` (`caddy/fuab-rules.caddy`, reaprofitables a
  producció), Caddyfile de proves, bloc de Nginx i script d'instal·lació
  `setup-dev.sh`.

### Canviat
- L'entorn de proves (branca `dev`) passa de DreamHost a un servidor de
  Hetzner (`china.fuab.cc`): Nginx fa de proxy i TLS davant d'un Caddy local.
- L'opció 在巴塞罗那学西班牙语 del menú 教育项目 enllaça a
  `/spanish-courses-in-barcelona/` a totes les pàgines.
- Els estils del hero de les landings es comparteixen entre
  `#hero-studyabroad` i `#hero-espanyol`; cada una té la seva imatge de fons.

## [0.2.0] - 2026-11-26

### Afegit
- Landing del programa Study Abroad (`studyabroad.html`) amb hero (imatge
  `estudiantxines01.jpg`, títol, quatre frases destacades i botó de contacte)
  i les seccions: programes (Pre-Established, Selected, BME), què t'emportes
  de l'experiència, tot el que necessites per a la teva estada, el teu camí a
  Barcelona (sis passos), testimonis, contacte i preguntes freqüents.
- Estils de la landing a `css/style.css` (secció 5b).
- Bloc de contacte reaprofitable a la landing Study Abroad: formulari (nom i
  cognoms, correu electrònic, perfil, comentaris i camp ocult `estudi`) i
  opció de contacte per WeChat amb codi QR.
- Codi QR de WeChat (`img/wechat-qr.png`) i nom del compte per cercar-lo
  («微信搜一搜»: 巴塞罗那自治大学基金会) al bloc de contacte i a la capa
  flotant de la landing Study Abroad.
- Pàgina provisional de producció (`provisional/index.html`), en xinès, amb
  el logotip i el missatge «这里将成为巴塞罗那自治大学（UAB）国际学生项目的家园。».
- Fitxer `.htaccess` (Apache) amb URL netes: cada pàgina es pot obrir com a
  subdirectori (`/studyabroad/` serveix `studyabroad.html`); les adreces
  `.html` antigues redirigeixen (301) a la versió neta.

### Canviat
- Nou menú principal a totes les pàgines: 关于FUAB (Sobre la FUAB), 教育项目
  (Programes educatius, desplegable amb Turisme i Direcció Hotelera, Espanyol a
  Barcelona, Màsters Oficials, Study Abroad i Programes a mida), 我们的校园 (El
  nostre Campus) i 巴塞罗那生活 (Vida a Barcelona). Traduccions pendents de
  revisió; només l'enllaç de Study Abroad és real (`/studyabroad/`).
- Desplegament per branques: `dev` es publica a DreamHost (proves) i `main`
  a Tencent (producció).
- A producció només es publica la carpeta indicada a `PROD_SOURCE`
  (ara `provisional/`); per publicar tota la web cal canviar-la a `./`.

### Pendent
- Adreça que processa el formulari de contacte (`action`).
- Imatge del codi QR de WeChat (`img/wechat-qr.png`).
- Contingut provisional a les seccions d'estada (descripcions), testimonis,
  contacte i preguntes freqüents.

## [0.1.0] - 2026-11-23

### Afegit
- Pàgina d'inici (`index.html`) amb les seccions de formació en turisme i
  hoteleria, cursos d'espanyol, màsters oficials, formació a mida i
  descobrir Barcelona.
- Pàgina interior (`interior.html`) amb els rànquings de la UAB (THE WUR 2024,
  QS 2024) i informació sobre la universitat.
- Fulls d'estil (`css/style.css`), script (`js/index.js`) i imatges.

[Sense publicar]: https://github.com/promociofuab/fuabchina/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/promociofuab/fuabchina/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/promociofuab/fuabchina/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/promociofuab/fuabchina/releases/tag/v0.1.0

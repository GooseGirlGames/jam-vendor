# jam-vendor

**jam-vendor** is a launcher system designed for showcasing multiple
small games on a single computer.  think of a vending machine selling
a bunch of little game jam games.

the list of games is configured in `games.json`.  use `wine` for windows
builds.  you'll also need `chromium`.

**jam-vendor** is powered by a server written in python.  start it by
running `./server.py` it starts a websocket server to which clients can
connect and send commands that will launch games.  after a configurable
idle time, games will close automatically.

before launching the first time, you'll need to symlink a theme from `themes/*` to `themes/theme.css` you can do this by using `theme.sh`, e.g. `./theme.sh 1`. you can change this at any time, even when live, just do a full reload (Shift-r) as browsers usally cache symlinked files.

a simple html frontend is provided.  launch a python-webserver with
`python -m http.server 1337` and navigate to
http://127.0.0.1:1337/frontend.html.

## classic theme
<a href="img/vendor-main.webp"><img width="49%" src="img/vendor-main.webp"></img></a>
<a href="img/vendor-detail.webp"><img width="49%" src="img/vendor-detail.webp"></img></a>

## original theme
<a href="img/vendor-main-orig.jpg"><img width="49%" src="img/vendor-main-orig.jpg"></img></a>
<a href="img/vendor-detail-orig.jpg"><img width="49%" src="img/vendor-detail-orig.jpg"></img></a>

## goosegirlgames theme
<a href="img/vendor-main-ggg.jpg"><img width="49%" src="img/vendor-main-ggg.jpg"></img></a>
<a href="img/vendor-detail-ggg.jpg"><img width="49%" src="img/vendor-detail-ggg.jpg"></img></a>

<hr/>
<div align="center">
    <i>made with 🪿 by GooseGirlGames</i>
</div>

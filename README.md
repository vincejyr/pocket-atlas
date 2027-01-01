# Pocket Atlas

*Your trips, drawn on a moving map.*

**Live: https://www.vcent.in/pocket-atlas/**

Turn your Google Maps Timeline into a short vertical video of everywhere you went, drawn like an old school atlas. No Timeline? Type your trips in. Show a full year, or pick any start and end date.

There is no sign-in, no server and no AI. Your Timeline file is read in your browser and never uploaded.

## Get your Timeline file
- **Android:** Settings → Location → Location services → Timeline → Export Timeline data
- **iPhone:** Google Maps → your picture → Settings → Personal content → Export Timeline data

Menu names can differ a little between phones. Timeline must have been switched on while you travelled.

## How it works
| Step | What happens |
|---|---|
| Read | `timeline.js` reads the Android, iPhone and older Takeout formats |
| Find trips | Visits become stays, short stops and airport layovers are dropped, and the place you spent most time in becomes home. Journeys under about 75 km are left out |
| Name places | Coordinates are matched to cities of 15,000 people or more (GeoNames) |
| Check | You can fix dates, cities and how you travelled, or leave trips out |
| Draw | D3 draws each frame on a canvas |
| Generate | WebCodecs makes a 1080×1920 MP4, frame by frame, at about 14 MB a minute. Share it from the page or download it |

Your edited trips are kept in this browser's local storage until you press "Start again". The raw file isn't kept.

The page loads its map, city list, fonts and libraries from public CDNs, so it needs an internet connection. Those requests contain nothing about your trips.

## Run it
```
python3 -m http.server 8765   # open http://localhost:8765
./build.sh                    # writes the public page to dist/
```
To open the page straight into your own trips, add a `trips.js` that sets `window.TRAVEL`, in the same shape as `sample.js`. It's gitignored. `deploy.sh` is specific to my site.

## Known limits
- Distances are straight lines between cities, except train and car routes with recorded points. Treat the totals as approximate.
- If the file doesn't say how you travelled, the page guesses and asks you to check.
- Tested with made-up files in each format. If yours doesn't work, open an issue, but **don't attach your Timeline file**: it shows where you live.
- Generating the video needs a browser with H.264 WebCodecs, such as a recent Chrome.

## Credits
Map: [Natural Earth](https://www.naturalearthdata.com/) via [world-atlas](https://github.com/topojson/world-atlas). Cities: [GeoNames](https://www.geonames.org/), CC BY 4.0. Built with [D3](https://d3js.org/) and [mp4-muxer](https://github.com/Vanilagy/mp4-muxer).

## License
MIT

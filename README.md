# Dear Data

**CreativeCoding Assignment**

This is my Dear Data 100 project as part of the IN1007 - Programming in Java course.

For this project, I tracked the songs I listen to most at each time of day (morning, evening and night) and visualised them as a vinyl record in Processing.

## How to read it

- 1 coloured line = 1 song
- 1 slice of the record = 1 day, going clockwise from the top
- Each ring is a time of day: morning (inner), evening (middle), night (outer)
- Further out within a ring = faster BPM
- Longer line = more plays
- Colour = genre (hip-hop, rnb, trap, soul, house, pop, afro)

## Controls

- K: show or hide the key
- 1 / 2 / 3: show only morning / evening / night
- 0: show all times of day
- Space: make the songs pulse at their BPM

The faster the BPM, the faster the pusling

## Files

- `songs.csv`: the data (date, song, artist, BPM, genre, plays, period)
- Main sketch: loads the data and handles key presses
- `Vinyl`: draws the record, rings and dates
- `Song`: draws one song as an arc
- `Key`: draws the key

## Data

Song listening data was collected by me. BPM data is from [songbpm.com](https://songbpm.com).

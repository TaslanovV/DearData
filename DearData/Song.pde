class Song {
  String Date;
  String Song;
  String Artist;
  int BPM;
  String Genre;
  int Plays;
  String Period;

  Song(TableRow row) {
    Date = row.getString("Date");
    Song = row.getString("Song");
    Artist = row.getString("Artist");
    BPM = row.getInt("BPM");
    Genre = row.getString("Genre");
    Plays = row.getInt("Plays");
    Period = row.getString("Period");
  }

  void display() {
    String group = groupGenre(Genre);

    //which day
    int dayNumber = days.index(Date);
    //which track
    int track = periodIndex(Period);
    //faster songs go further out in their track
    float r = map(BPM, 70, 175, vinyl.trackInnerRadius[track] + 6, vinyl.trackOuterRadius[track] - 6);
    //direction of the song's day
    float angle = vinyl.dayAngle(dayNumber);
    //more plays = longer arc
    float length = map(Plays, 0, 12, 0, radians(360.0 / days.size()) * 0.85);

    //fade songs that aren't in the chosen time of day
    float alpha = 255;
    if (trackShown != -1 && track != trackShown) {
      alpha = 30;
    }

    //arc for the song
    noFill();
    stroke(groupColour(group), alpha);

    //code for the pulsing
    int beat = int(3600.0 / BPM);
    if (pulsing && frameCount % beat < beat / 2) {
      strokeWeight(9);
    } else {
      strokeWeight(5);
    }
    strokeCap(ROUND);
    arc(vinyl.center.x, vinyl.center.y, r * 2, r * 2, angle - length / 2, angle + length / 2);
  }

  //which track each time of day goes on
  int periodIndex(String period) {
    if (period.equals("Morning")) {
      return 0;
    } else if (period.equals("Evening")) {
      return 1;
    } else {
      return 2;
    }
  }

  //generalization for the group
  String groupGenre(String genre) {
    String lowerGenre = genre.toLowerCase();

    if (lowerGenre.contains("soul") && !lowerGenre.contains("rnb")) {
      return "soul";
    } else if (lowerGenre.contains("rnb")) {
      return "rnb";
    } else if (lowerGenre.contains("trap")) {
      return "trap";
    } else if (lowerGenre.contains("hip-hop") || lowerGenre.contains("rap")) {
      return "hip-hop";
    } else if (lowerGenre.contains("afro")) {
      return "afro";
    } else if (lowerGenre.contains("house")) {
      return "house";
    } else {
      return "pop";
    }
  }
}

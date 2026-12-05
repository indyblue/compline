# Weekly Compline sources

The seven-day edition follows the traditional Roman weekly psalter, continuing
the Sunday cycle and seasonal material supplied in this project. Psalm numbers
are those of the Latin Vulgate/Gallican psalter, rather than modern Hebrew
numbering. The A5 layout remains an edition for review and further rework.

## Psalms and weekly order

The weekly order was taken from the existing local transcription
`/home/user/www/gabc/breviarium/txt/temp/Psalmi minor.txt`, sections
`Day0 Completorium` through `Day6 Completorium`. The Sunday text and notation
are the original project's. Weekday Latin texts were copied from
`/home/user/www/brevrom/b/content/00/Psalm/` into `data/psalms/`, preserving the
existing divisions. That local project is copyright 2025 indyblue, MIT licensed.

| Day | Psalms | Tone outside Paschaltide |
| --- | --- | --- |
| Sunday | 4, 90, 133 | VIII G |
| Monday | 6, 7 I, 7 II | VIII G |
| Tuesday | 11, 12, 15 | VIII G |
| Wednesday | 33 I, 33 II, 60 | III a |
| Thursday | 69, 70 I, 70 II | VIII G |
| Friday | 76 I, 76 II, 85 | VII c |
| Saturday | 87, 102 I, 102 II | V a |

Each division concludes with the doxology. First-verse notation and psalm
pointing were prepared using the public-domain jgabc psalm-tone tool and its
Latin Hypher patterns already available locally under
`/home/user/www/gabc/jgabc-psalm-tool-etc/` and `/home/user/www/gabc/etc/`.
The resulting TeX files are checked in and directly editable; these external
tools and directories are not needed to build the PDF. This preparation does
not replace a singer's proofread of all cadence pointing before publication.

## Antiphons and ferial hymn

Weekday antiphons are GABC transcriptions by Andrew Hinkley and subsequent
GregoBase contributors, sourced from the 1961 Liber Usualis and 1960 Liber
antiphonarius. Source and transcriber metadata are preserved in each score.
Initials and asterisks were adapted to this project's red decorative style.
GregoBase releases its transcriptions under [CC0](https://gregobase.selapa.net/?page_id=2).

- Monday: [Salvum me fac](https://gregobase.selapa.net/chant.php?id=2683), LU pp. 283, 285.
- Tuesday: [Tu Domine](https://gregobase.selapa.net/chant.php?id=2125), LU pp. 288–289.
- Wednesday: [Immittet Angelus](https://gregobase.selapa.net/chant.php?id=2609), LU pp. 293–294.
- Thursday: [Adjutor meus](https://gregobase.selapa.net/chant.php?id=2011), LU pp. 298, 300.
- Friday: [Voce mea](https://gregobase.selapa.net/chant.php?id=2819), LU pp. 305, 307.
- Saturday: [Intret oratio mea](https://gregobase.selapa.net/chant.php?id=1848), LU pp. 313, 316.
- Ferial hymn: [Te lucis ante terminum](https://gregobase.selapa.net/chant.php?id=13354), Liber antiphonarius (1960), p. 58.

The shared Paschal antiphon is the original Sunday's Alleluia, also listed
throughout the week in the [Liber Usualis index](https://gregobase.selapa.net/source.php?id=3).
All Paschal psalms use tone VIII G. Separate pointed versions are included
only for the three weekdays whose ordinary tones differ.

## Scope

This is the ordinary weekly cycle, not a calendar engine. Proper feast-day,
Triduum, and other exceptional rubrics still need to be followed separately.
The original document's seasonal hymns, Marian antiphons, opening abbreviations
(including its abbreviated Confiteor), and prayer texts are retained in the
shared sections. Their presence is not a new harmonization of all historical
rubrical editions.

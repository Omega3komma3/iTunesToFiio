# Description
When exporting a .m3u or .m3u8 Playlist from iTunes/Music the Format of the Playlist is something like this:
```
#EXTM3U
#EXTINF:274,Give Life Back to Music - Daft Punk
{Path to Library}/Daft Punk/Random Access Memories/1-01 Give Life Back to Music.m4a
#EXTINF:322,The Game of Love - Daft Punk
{Path to Library}/Daft Punk/Random Access Memories/1-02 The Game of Love.m4a
```

The Fiio Music app, however expects the Playlists to be formatted like this:
```
{Path to Library}/Music/Daft Punk/Random Access Memories/1-01 Give Life Back to Music.m4a
{Path to Library}/Music/Daft Punk/Random Access Memories/1-02 The Game of Love.m4a
```

This CLI converts a iTUnes/Music Playlist to a Fiio compatible Playlist.

# Usage
```
iTunesToFiio -i {PathToPlaylist} -o {PathToMusicLibrary} -n {PathToFiioLibrary}
```

## PathToMusicLibrary
This should be the path to the Folder, that contains all of the music Files from the Playlist.
This assumes you have consolidated your Library.

## PathToMusicLibrary (Sorta Optional)
This is the Path to the Music Files for your Fiio,

To ge this path export a playlist from your Fiio DAP and check the Prefix, for me it is 
```
/storage/external_sd1
```

Assuming the Library on your Fiio is in the root directory of the first SD Card it should match the Default, and -n {PathToFiioLibrary} can be omitted.

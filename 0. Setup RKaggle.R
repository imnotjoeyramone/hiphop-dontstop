library(RKaggle)
library(readr)

spotify_dataset <- RKaggle::get_dataset("solomonameh/spotify-music-dataset")

high_popularity <- spotify_dataset[[1]] 
write_rds(high_popularity, "data/spotify_high_popularity.rds")

low_popularity <- spotify_dataset[[2]]
write_rds(low_popularity, "data/spotify_low_popularity.rds")


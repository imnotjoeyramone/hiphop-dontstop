library(tidyverse)
library(readr)

track_data <- read_rds("data/track_data.rds")

ggplot(track_data, aes(x=track_number))+
  geom_boxplot()

track_numbers <- 
  track_data %>% 
  select(track_id, track_name, track_number, track_popularity, artist_name, album_id, album_name) %>% 
  group_by(album_id) %>% 
  mutate(tracks_on_album = max(track_number),
         compilation_album = case_when(tracks_on_album > 25 ~ TRUE,
                                       str_detect(tolower(album_name), "best of|collection|what i call") == TRUE ~ TRUE,
                                                 TRUE ~ FALSE))

comps <- track_numbers %>% filter(compilation_album == TRUE)

model <- lm(track_popularity ~ track_number, data = track_data)

r2 <- summary(model)$adj.r.squared
p <- summary(model)$fstatistic %>% (\(x) pf(x[1], x[2], x[3], lower.tail = FALSE))()

ggplot(track_data, aes(x = track_number, y=track_popularity))+
  geom_point()+
  geom_smooth(method = "lm", se = FALSE) +
  annotate(
    "text",
    x = 95, y = 85,
    label = paste0("Adj. R² = ", round(r2, 5), "\n p-value = ", round(p, 5)),
    hjust = 1)


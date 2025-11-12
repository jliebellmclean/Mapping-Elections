# Author: Julia Liebell-McLean
# Date: November 7, 2025
# Title: Week 10 Assignment - State Data
# Purpose: Create maps of 2016 and 2020 election results, at the state level

# Load maps data for US states from the maps package
us_states <- map_data("state")
head(us_states)

# Use the 2016 election in the Healy package. Store it as an object
election16 <- election |>
  # Drop columnns we won't use
  select(-pct_clinton, -pct_trump, -pct_johnson, -pct_other, -clinton_vote,
         -trump_vote, -johnson_vote, -other_vote, -ev_dem, -ev_rep, -ev_oth, -census)

# Use the 2020 election results data, downloaded from the class drive.
election20 <- read.csv("data\\2020results.csv")

# Generate some additional for 2020:
election20 <- election20 |>
  # percent dem and rep
  mutate(pctdem20 = dem / (dem + rep)) |>
  mutate(pctrep20 = rep / (dem + rep)) |>
  # a leaning value: positive number indicates the state leans democrat
  mutate(pctlean20 = pctdem20 - pctrep20) |>
  mutate(winner20 = ifelse(pctlean20 > 0, "democrat", "republican"))
  
# Make all the state and party names lowercase in both year datasets
election16 <- election16 |>
  mutate(across(c(state, party), tolower))
election20$state <- tolower(election20$state)


# Change "region" in the location data to be "state"
us_states <- us_states |>
  rename(state = region)

# Merge the election data from both 2016 and 2020 onto the location data
states <- us_states |> 
  left_join(election16, by = "state")

states <- states |>
  left_join(election20, by = "state")

states

# Calculate the swing, by state, between 2016 and 2020
states <- states |>
  mutate(swing = pctlean20 - (0.01 * d_points))

# Take the same data, but group it by state, so that it can be used for a statebins graphic
states_grouped <- states |>
  group_by(state) |>
  summarize(
    swing = mean(swing),
    state_po = state_po[1]
  )

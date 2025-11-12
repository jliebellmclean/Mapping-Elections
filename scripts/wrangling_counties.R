# Author: Julia Liebell-McLean
# Date: November 10, 2025
# Title: Week 10 Assignment - County Data
# Purpose: Create maps of 2016, 2020, and 2024 election results, by county

# Pull location data about US counties, from Healy
county_map<-county_map

p <- ggplot(data = county_map,
            mapping = aes(x = long, y = lat,
                          group = group))

p1 <- p + geom_polygon(fill = "white", color = "black")
p1

# Also use  county data, from Healy, with county-level statistics:
county_data<-county_data

# Merge the county data (statistics) onto the county map data (lat/long). This will 
# drop the rows about the overall US and the states.
county_full <- left_join(county_map, county_data, by = "id")

# Drop some columns that we will not use for maps
county <- county_full |>
  select(-order, -hole, -piece, -census_region, -pop_dens4,
  -pop_dens6, -pop, -black, -travel_time, -land_area, -hh_income, -su_gun4, 
  -su_gun6, -votes_dem_2016, -votes_gop_2016, -total_votes_2016, -diff_2016, 
  -per_dem_2012, -per_gop_2012, -diff_2012, -winner, -winner12,
  -partywinner12, -flipped, -female, -white) 

# Calculate the county lean in 2016
county <- county |>
  mutate(lean16 = per_dem_2016 - per_gop_2016)

# Use the 2020 election county results data, downloaded from the class drive.
election20 <- read.csv("data\\2020results_county.csv")

# Select only the columns that will help calculate the winner and the party lean
# Calculate party lean from the dem/gop breakdown
election20 <- election20 |>
  select(county_fips, per_gop, per_dem) |>
  mutate(lean20 = per_dem - per_gop,
         winner20 = ifelse(lean20 > 0, "democrat", "republican")) |>
  select(-per_dem, -per_gop) |>
  rename(fips = county_fips)

# Merge the 2020 data onto the larger county dataset
county <- left_join(county, election20, by = "fips")

# Read in the 2024 data, with county election results. The data is from the MIT
# Election Data and Science Lab. The full citation is below:
election24 <- read.csv("data\\countypres_2000-2024.csv")

# Citation:
# MIT Election Data and Science Lab, 2018,
# "County Presidential Election Returns 2000-2024",
# https://doi.org/10.7910/DVN/VOQCHQ, Harvard Dataverse, V16;
# countypres_2000-2024.tab [fileName], UNF:6:Xd/5P8rOda0RDmZRip+hHg== [fileUNF]

# Clean up the data set so that we have only information from 2024
election24 <- election24 |>
  filter(year == 2024) |>
  # Keep only the entries for the two major party candidates
  filter(party %in% c("DEMOCRAT", "REPUBLICAN")) |>
  # Drop unnecessary columns
  select(county_fips, party, candidatevotes, totalvotes) |>
  # Group by county fips
  group_by(county_fips, party, totalvotes) |>
  summarise(candidatevotes = sum(candidatevotes, na.rm = TRUE), .groups = "drop") |>
  # Pivot wider to have only one row per county
  pivot_wider(names_from = party, values_from = candidatevotes) |>
  # Calculate vote share
  mutate(pctdem24 = DEMOCRAT / totalvotes,
         pctgop24 = REPUBLICAN / totalvotes,
         # Calculate the lean
         lean24 = pctdem24 - pctgop24) |>
  # Rename the fips column for easy merging
  rename(fips = county_fips) |>
  # Drop the columns we won't want
  select(fips, lean24)

# Merge 2024 data onto the county dataset
county <- left_join(county, election24, by = "fips")

# Calculate swings for three time periods
county <- county |>
  mutate(swing1620 = lean20 - lean16,
         swing2024 = lean24 - lean20,
         swing1624 = lean24 - lean16)

# Author: Julia Liebell-McLean
# Date: November 7, 2025
# Title: Week 10 Assignment - Master Document
# Purpose: Create maps of 2016, 2020, and 2024 election results

library(devtools)
library(maps)
library(tidyverse)
library(socviz)
library(scales)
library(cowplot)
library(statebins)

# Set the working directory
setwd("C:\\Users\\julia\\OneDrive\\Documents\\GitHub\\Mapping-Elections")

# Pull the wrangled state data set with information about winners, location data,
# and vote margins for the 2016 and 2024 elections.
source("scripts/wrangling_states.R")

# Draw state-level graphs for 2020 and 2016-2020 swings
source("scripts/maps_states.R")

# Data wrangle for county level data
source("scripts/wrangling_counties.R")

# Graphs the county level maps
source("scripts/maps_counties.R")

# Graph the map of Syracuse as well as the ACC schools maps
source("scripts/syracuse.R")
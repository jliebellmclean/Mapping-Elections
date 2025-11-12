# Author: Julia Liebell-McLean
# Date: November 10, 2025
# Title: Week 10 Assignment - Additional Maps
# Purpose: Create a US map with Syracuse University and ACC schools


# Begin plotting,
p <- ggplot(data = states,
            aes(x = long, y = lat,
                group = group))
p

# Add on the statelines and fix the party colors.
# This is now a base map; we can adjust the projections
p1 <- p +
  geom_polygon(fill = "gray90", color = "black", size = 0.1)
p1

# Read in CSV data for ACC school locations (which I made myself)
acc <- read.csv("data\\acc_schools.csv")

# Add points and labels for ACC schools to the base map
p2 <- p1 +
      geom_point(data = acc,
             aes(x = Longitude, y = Latitude),
             color = "red", size = 2,
             inherit.aes = FALSE) +
      geom_text(data = acc,
            aes(x = Longitude, y = Latitude, label = Nickname),
            size = 3, vjust = -0.5, check_overlap = TRUE,
            fontface = "bold",
            inherit.aes = FALSE)

p2

# Save the map
ggsave("figures/accschools.png", p2, width = 6, height = 4, dpi = 300)

# Now filter out just Syracuse
cuse <- acc |>
  filter(Name == "Syracuse University")

# Add the point for Syracuse to the base US map
p3 <- p1 +
  geom_point(data = cuse,
             aes(x = Longitude, y = Latitude),
             shape = 8,
             color = "blue", size = 4,
             inherit.aes = FALSE)
p3

# Save the Syracuse Map
ggsave("figures/syracuse.png", p3, width = 6, height = 4, dpi = 300)
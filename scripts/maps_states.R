# Author: Julia Liebell-McLean
# Date: November 7, 2025
# Title: Week 10 Assignment - State Graphs
# Purpose: Create maps of 2016 and 2020 state-level results


# Adjust party colors
party_colors <- c("#2E74C0", "#CB454A") 

# Begin plotting,
p <- ggplot(data = states,
            aes(x = long, y = lat,
                group = group, fill = winner20))
p

# Add on the statelines and fix the party colors.
# This is now a base map; we can adjust the projections
p1 <- p +
      geom_polygon(color = "gray90", size = 0.1) +
      scale_fill_manual(values = party_colors)
      
# Plot with an Albers projection
albers <- p1 +
          coord_map(projection = "albers", lat0 = 39, lat1 = 45) +
          labs(title = "Election Results 2020, Albers", fill = NULL)
albers

ggsave("figures/alber_state20.png", albers, 
              width = 10, height = 7, dpi = 300)

# Plot with a Mercator projection
mercator <- p1 +
            coord_map(projection = "mercator") +
            labs(title = "Election Results 2020, Mercator", fill = NULL)
mercator

ggsave("figures/mercator_state20.png", mercator, 
       width = 10, height = 7, dpi = 300)

# Plot using statebins
sb <- statebins(subset(election20,
                       state != "district of columbia"),
                state_col = "state_po", value_col = "pctlean20", name = "2020 Margin of Victory",
                dark_label = "black", light_label = "black", round = TRUE) +
  scale_fill_gradient2(low = "red", mid = "white", high = "royalblue", midpoint = 0) +
  theme_statebins(legend_position = "right") +
  labs(title = "2020 Margin of Victory", fill = NULL) +
  guides(fill = FALSE)

sb

ggsave("figures/statebins20.png", sb, 
       width = 10, height = 7, dpi = 300)

# Graph the swing, by state, using an Albers projection
p <- ggplot(data = states,
            aes(x = long, y = lat,
                group = group, fill = swing)) +
    geom_polygon(color = "gray90", size = 0.1) +
    scale_fill_gradient2(low = "red", mid = "white", high = "royalblue", midpoint = 0)

albers_swing <- p +
  coord_map(projection = "albers", lat0 = 39, lat1 = 45) +
  labs(title = "2016-2020 Swing, Albers", fill = NULL)
albers_swing

ggsave("figures/albers_swing.png", albers_swing, 
       width = 10, height = 7, dpi = 300)

# And now, the swing with statebins
sb_swing <- statebins(subset(states_grouped,
                       state != "district of columbia"),
                state_col = "state_po", value_col = "swing", name = "2016 - 2020 Swing",
                dark_label = "black", light_label = "black", round = TRUE) +
  scale_fill_gradient2(low = "red", mid = "white", high = "royalblue", midpoint = 0) +
  theme_statebins(legend_position = "right") +
  labs(title = "2016-2020 Swing", fill = NULL) +
  guides(fill = FALSE)

sb_swing

ggsave("figures/statebins_swing.png", sb_swing, 
       width = 10, height = 7, dpi = 300)

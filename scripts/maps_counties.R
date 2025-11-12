# Author: Julia Liebell-McLean
# Date: November 10, 2025
# Title: Week 10 Assignment - County Graphs
# Purpose: Create maps of 2016, 2020, and 2024 political results and demographics


# Graph population density
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = pop_dens, 
                          )) +
      geom_polygon(color = "gray90", size = 0.05) + 
      coord_equal() + 
      scale_fill_brewer(palette="Purples",
                        labels = c("0-10", "10-50", "50-100", "100-500",
                                    "500-1,000", "1,000-5,000", ">5,000")) +
      labs(fill = "Population per\nsquare mile") +
      theme_map() +
      guides(fill = guide_legend(nrow = 1)) + 
      theme(legend.position = "bottom")

# Save the image
ggsave("figures/pop_dens.png", p, dpi = 300)

# Graph Black population
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = pct_black, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_brewer(palette="Blues") +
  labs(fill = "US Population, Percent Black") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/pct_black.png", p, dpi = 300)

# Graph the 2016 winner
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = partywinner16, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_manual(
    values = c("Democrat" = "#2E74C0", "Republican" = "#CB454A"),
    labels = c("Democrat", "Republican")) +
  labs(fill = "2016 Election Winner") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/winner16.png", p, dpi = 300)

# Graph the 2020 winner
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = winner20, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_manual(
    values = c("democrat" = "#2E74C0", "republican" = "#CB454A"),
    labels = c("democrat", "republican")) +
  labs(fill = "2020 Election Winner") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/winner20.png", p, dpi = 300)

# Graph 2016 lean
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = lean16, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = " County Lean, 2016") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/lean16.png", p, dpi = 300)

# Graph 2020 lean
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = lean20, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = " County Lean, 2020") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/lean20.png", p, dpi = 300)

# Graph 2024 lean
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = lean24, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = " County Lean, 2024") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/lean24.png", p, dpi = 300)

# Graph shift between 2016 and 2020
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = swing1620, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = "Vote Shift, 2016-2020") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/swing1620.png", p, dpi = 300)

# Graph shift between 2020 and 2024
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = swing2024, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = "Vote Shift, 2020-2024") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/swing2024.png", p, dpi = 300)

# Graph shift between 2016 and 2024
p <- ggplot(data = county,
            mapping = aes(x = long, y = lat,
                          group = group,
                          fill = swing1624, 
            )) +
  geom_polygon(color = "gray90", size = 0.05) + 
  coord_equal() + 
  scale_fill_gradient2(
    low = "#CB454A",     
    mid = "white",
    high = "#2E74C0",
    midpoint = 0,
    name = "Vote Shift, 2016-2024") +
  theme_map() +
  guides(fill = guide_legend(nrow = 1)) + 
  theme(legend.position = "bottom")

# Save the image
ggsave("figures/swing1624.png", p, dpi = 300)

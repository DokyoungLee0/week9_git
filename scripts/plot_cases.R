# plot_cases.R
#
# Week 9: a small script to practise Git on. It plots the weekly number of
# malaria cases in one district of Amani, 2020-2024.
#
# Inputs:
#   - testing_weekly, from the RCodingSupport package
#
# ------------------------------------------------------------------

library(RCodingSupport)
library(ggplot2)

# keep the weeks for one district
one_district <- testing_weekly[testing_weekly$district == "Lusenga", ]

# weekly cases over time
p <- ggplot(one_district, aes(x = week_start, y = cases)) +
  geom_col() + # for bar chart
  labs(title = "Weekly malaria cases in Lusenga") +
  theme_minimal()
print(p)

# choosing Tendaji
one_district2 <- testing_weekly[testing_weekly$district == "Tendaji", ]
p2 <- ggplot(one_district2, aes(x = week_start, y = cases)) +
  geom_col() +
  labs(title = "Weekly malaria cases in Tendaji") +
  theme_minimal()
print(p2)

# save the figure and the numbers behind it
dir.create("outputs", showWarnings = FALSE)
ggsave("outputs/cases_tendaji.png", p, width = 8, height = 4)
write.csv(one_district2, "outputs/cases_tendaji.csv", row.names = FALSE)

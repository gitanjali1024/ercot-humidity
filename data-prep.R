
library(tidyverse)
library(riem)

dir.create("data", showWarnings = FALSE)

# ERCOT demand
ercot <- read_csv(c("data/raw/EIA930_BALANCE_2025_Jan_Jun.csv",
                    "data/raw/EIA930_BALANCE_2025_Jul_Dec.csv")) |>
  filter(`Balancing Authority` == "ERCO") |>
  mutate(datetime = mdy_hms(`UTC Time at End of Hour`, tz = "UTC")) |>
  select(datetime, `Demand (MW)`)

write_csv(ercot, "data/ercot_demand_2025.csv")

# RIEM weather
stations <- c("IAH", "DFW", "SAT", "AUS")

weather_raw <- map(stations, \(s) riem_measures(s,
                                                 date_start = "2025-01-01",
                                                 date_end   = "2026-01-01")) |>
  list_rbind()

weather <- weather_raw |>
  # bin weather data to match ERCOT hour ending data
  mutate(datetime = ceiling_date(valid, "hour")) |>
  # average within each station and hour
  summarise(tmpf = mean(tmpf, na.rm = TRUE),
            dwpf = mean(dwpf, na.rm = TRUE),
            .by = c(station, datetime)) |>
  # average across the four stations
  summarise(tmpf = mean(tmpf, na.rm = TRUE),
            dwpf = mean(dwpf, na.rm = TRUE),
            n_stations = n(),
            .by = datetime) |>
  arrange(datetime)

write_csv(weather, "data/weather_2025.csv")
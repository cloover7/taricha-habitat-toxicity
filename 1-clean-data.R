# load packages
library(tidyverse)
library(lubridate)

# load data
counts_raw <- read_csv('data/newt-counts.csv')
ttx_raw <- read_csv('data/ttx.csv')

# rename newt count data cols
counts_renamed <- counts_raw |> rename(
  trip_number = `Trip Number`,
  date = Date,
  adults = `Adult Newts`,
  larvae = `Larvae`,
  egg_masses = `Egg Masses`,
  rgp_adults = `RGP Adults`,
  rgp_larvae = `RGP Larvae`,
  rgp_egg_masses = `RGP Egg Masses`
)
# filter, keep certain cols, change to datetime
counts <- counts_renamed |> 
    filter(!(trip_number == 3.5)) |>
    select(date, adults:rgp_egg_masses) |> 
    mutate(date = mdy(date))

# group by to get daily sum for whole pond
g_counts <- counts |> 
    group_by(date) |> summarise(
        adults = sum(adults),
        larvae = sum(larvae),
        egg_masses = sum(egg_masses),
        rgp_adults = sum(rgp_adults),
        rgp_larvae = sum(rgp_larvae),
        rgp_egg_masses = sum(rgp_egg_masses)
    )

# standardize ttx data cols
ttx_renamed <- ttx_raw |> rename(
    sample_id = `Sample name`,
    date = `Date Collected`,
    pond = Pond,
    ttx = `TTX Results (ng/mL)`
)

# filter, keep certain cols, change to datetime
ttx <- ttx_renamed |> 
    slice(-(1:4), -(89:91), -(95:101)) |> 
    filter(Area != 'I') |> 
    select(sample_id, date, pond, ttx) |> 
    mutate(date = mdy(date))

# group ttx data
g_ttx <- ttx |> 
    group_by(date, pond) |> 
    summarize(mean_ttx = mean(ttx[ttx != 0])) |> # take means excluding 0s for samples with TTX > 0
     mutate(mean_ttx = replace_na(mean_ttx, 0))

# pivot table to get ttx and rgp_ttx cols
pg_ttx <- g_ttx |> 
    pivot_wider(names_from = pond, values_from = mean_ttx) |> 
    rename(
        ttx = JP,
        rgp_ttx = RGP
    )

# combine dfs
counts_ttx <- full_join(g_counts, pg_ttx)

# add combined data to output folder
write_csv(counts_ttx, 'output/combined_clean.csv')

# pivot counts table
p_counts <- g_counts |> 
    pivot_longer(
        cols = c(adults, larvae, egg_masses, rgp_adults, rgp_larvae, rgp_egg_masses), 
        names_to = 'life_stage', 
        values_to = 'count'
        ) |> 
    mutate(pond = case_when( # add pond column
        str_starts(life_stage, 'rgp') ~ 'RGP',
        .default = 'JP'
    )) |> 
    mutate(life_stage = case_when( # remove rgp_ values in life stage column
        str_starts(life_stage, 'rgp_adults') ~ 'adults',
        str_starts(life_stage, 'rgp_larvae') ~ 'larvae',
        str_starts(life_stage, 'rgp_egg_masses') ~ 'egg_masses',
        .default = life_stage
    ))

# add counts data (for graph 1) to output folder
write_csv(p_counts, 'output/counts_clean.csv')

# add ttx data (for graph 2) to output folder
write_csv(g_ttx, 'output/ttx_clean.csv')

# convert ttx to 1 and 0
b_counts_ttx <- counts_ttx |> 
    mutate(ttx = ifelse(ttx > 0, 1, ttx))

# add binomial counts + ttx data (for glm)
write_csv(b_counts_ttx, 'output/b_counts_ttx.csv')


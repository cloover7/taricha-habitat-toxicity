# Do Toxic Newts Mean a Toxic Environment?

![California newts. Source: ABPosters](https://as1.ftcdn.net/v2/jpg/18/60/82/46/1000_F_1860824606_f2v1gHI0WMWcfdVms6aBpgF0Bj1EV7bK.jpg)

[Blog post](https://cloover7.github.io/taricha-habitat-toxicity/reports/blog-post.html)

## Purpose

This repository hosts an analysis and blog post on the effect of Pacific newt abundance on toxicity presence in their habitat. Pacific newts are a genus of newt in California that possess tetrodotoxin, a chemical over 1000x stronger than cyanide, on the surface of their skin. It is also the toxin used by pufferfish! Since this toxin is water-soluble and so dangerous, it is important to know whether it may be leaching from these newts into their aquatic environment.

## Repository Structure

 ```
    .
    ├── README.md
    ├── _quarto.yml # tells Quarto to render your blog post into docs/
    ├── 1-clean-data.R # R script to produce cleaned data in output folder
    ├── .gitignore
    ├── LICENSE
    ├── docs/  # rendered blog post, published with GitHub Pages
    ├── data/       # raw input data and metadata (never edited by hand)
        └── newt-counts.csv
        └──ttx.csv
    ├── output/     # cleaned data and other intermediate files
        └── b_counts_ttx.csv
        └── combined_clean.csv
        └── counts_clean.csv
        └── ttx_clean.csv
    └── reports/
        └── blog-post.qmd

```

## Data Access

All raw data used is housed in the `data` folder in this repository

## Authors

Erin Yang

## References

[EDS 222 Final Project](https://eds-222-stats-f26.github.io/final-project.html)
Data collected by Erin Yang 2025-2026

*** Settings ***
Library    Browser
Resource   ../resources/imdb_keywords.robot

*** Test Cases ***
Collect IMDb Top 50 Movies
    Open IMDb Top Rated Movies Page
    ${movies}=    Get Top 50 Movies Data
    Save Movies To CSV    ${movies}    output/imdb_top_50.csv
    Close Browser Window

*** Settings ***
Library    Browser
Library    Collections
Library    String
Library    OperatingSystem
Library    Process
Library    ${CURDIR}/MovieExtractorLibrary.py


*** Keywords ***

Open IMDb Top Rated Movies Page
    New Browser    chromium    headless=false
    New Page    https://www.imdb.com/chart/top/
    Sleep    4s
    
    # Close consent popup - click Accept button
    Click    button:has-text("Accept")
    Sleep    3s


Get Top 50 Movies Data
    [Documentation]    Extract top 50 movies from IMDb list
    
    ${movies}=    Create List
    Sleep    3s
    
    # Get all li elements
    @{all_li}=    Get Elements    li
    ${total_li}=    Get Length    ${all_li}
    Log    Found ${total_li} li elements    level=INFO
    
    # Process up to 300 elements
    FOR    ${idx}    IN RANGE    0    300
        # Get element and extract text - exit if no element
        TRY
            ${row}=    Get Element    li >> nth=${idx}
            ${text}=    Get Text    ${row}
        EXCEPT
            Exit For Loop
        END
        
        # Use the library method directly - text is passed as argument
        ${result}=    Extract Movie Data    ${text}
        
        # Skip if extraction failed
        IF    ${result} is None
            Continue For Loop
        END
        
        # Create movie dictionary from result
        ${movie}=    Create Dictionary
        ...    Rank=${result['rank']}
        ...    Title=${result['title']}
        ...    Year=${result['year']}
        ...    Rating=${result['rating']}
        ...    OTT=${result['ott']}
        
        Append To List    ${movies}    ${movie}
        Log    ✓ ${result['rank']}. ${result['title']}    level=INFO
        
        # Stop at 50 movies
        IF    ${movies.__len__()} >= 50
            Exit For Loop
        END
    END
    
    Log    Extracted ${movies.__len__()} movies successfully    level=INFO
    RETURN    ${movies}


Save Movies To CSV
    [Arguments]    ${movies}    ${filepath}
    ${csv_lines}=    Create List    Rank,Title,Year,Rating,OTT
    
    FOR    ${movie}    IN    @{movies}
        ${rank}=    Get From Dictionary    ${movie}    Rank
        ${title}=    Get From Dictionary    ${movie}    Title
        ${title}=    Replace String    ${title}    "    ""
        ${year}=    Get From Dictionary    ${movie}    Year
        ${rating}=    Get From Dictionary    ${movie}    Rating
        ${ott}=    Get From Dictionary    ${movie}    OTT
        
        ${row}=    Catenate    SEPARATOR=,    ${rank}    "${title}"    ${year}    ${rating}    "${ott}"
        Append To List    ${csv_lines}    ${row}
    END
    
    ${content}=    Evaluate    '\\n'.join(${csv_lines})
    Create File    ${filepath}    ${content}
    Log    ✓ Saved ${csv_lines.__len__()-1} movies to ${filepath}    level=INFO
    RETURN    ${filepath}


Close Browser Window
    Close Browser
    Log    ✓ Browser closed    level=INFO

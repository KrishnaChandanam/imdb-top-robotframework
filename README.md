# IMDb Top 50 Movies Scraper

Automatically extract the top 50 rated movies from IMDb and save them to a CSV file using Robot Framework.

## What This Does

- 🎬 Visits IMDb's top-rated movies page
- 📊 Extracts movie data (rank, title, year, rating)
- 💾 Saves everything to a CSV file
- ⚡ Runs automatically with no manual clicks needed

## Project Files

```
├── tests/imdb_scraping_test.robot       # Test file that runs everything
├── resources/
│   ├── imdb_keywords.robot              # How to extract movie data
│   └── MovieExtractorLibrary.py          # Data extraction logic
├── output/imdb_top_50.csv               # Results (created when you run it)
├── requirements.txt                      # Python packages needed
└── robot.yaml                            # Robot Framework settings
```

## What You Need

- **Python 3.8** or newer
- **macOS, Linux,** or **Windows**

## How to Setup

### Step 1: Create Virtual Environment

```bash
python3 -m venv venv
source venv/bin/activate
```

On Windows:
```bash
venv\Scripts\activate
```

### Step 2: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 3: Initialize Browser

```bash
rfbrowser init
```

This downloads the browser needed to visit IMDb. Done!
- Code completion
- Debugging capabilities
- Test execution from VSCode

## How to Run

### Option 1: From Terminal

```bash
robot tests/imdb_scraping_test.robot
```

That's it! The script will:
1. Open a browser
2. Go to IMDb top movies
3. Collect 50 movies
4. Save to `output/imdb_top_50.csv`

### Option 2: From VSCode

1. Install the "Robot Framework Language Server" extension
2. Open `tests/imdb_scraping_test.robot`
3. Click the "Run Test" button above the test name
4. Watch it run in the terminal

## What You Get

The script creates a file called `output/imdb_top_50.csv` with this format:

```csv
Rank,Title,Year,Rating,OTT
1,"The Shawshank Redemption",1994,9.3,"N/A"
2,"The Godfather",1972,9.2,"N/A"
3,"The Dark Knight",2008,9.1,"N/A"
...
50,"Modern Times",1936,8.5,"N/A"
```

## Quick Troubleshooting

**Error: Browser not found**
```bash
rfbrowser init
```

**Error: Module not found**
```bash
pip install -r requirements.txt
```

**Error: Robot command not found**
Make sure you activated the virtual environment:
```bash
source venv/bin/activate
```

## How It Works (Simple Version)

1. **Open Page**: Visits https://www.imdb.com/chart/top/
2. **Wait & Click**: Closes any popup dialogs
3. **Read Movies**: Gets all 50 movie titles and info
4. **Save Data**: Writes everything to a CSV file

## Detailed Folder & File Descriptions

### 📁 **tests/** Folder
**Purpose**: Contains all test files that Robot Framework runs  
**Why Created**: Robot Framework looks for test files in specific locations. This folder keeps tests organized and separate from helper code.

---

#### 📄 **tests/imdb_scraping_test.robot**
**Purpose**: The main test automation script that orchestrates everything  
**Why Created**: This is the entry point that runs the entire scraping process. It tells Robot Framework what steps to follow in order.

**What It Does**:
- Calls the keyword to open IMDb website
- Calls the keyword to extract 50 movies
- Calls the keyword to save data to CSV
- Closes the browser when done

**How It Works**: 
It reads like a recipe - each line is a step that Robot Framework knows how to do. It uses keywords (instructions) defined in the resources folder.

---

### 📁 **resources/** Folder
**Purpose**: Stores helper files (keywords and libraries) that the test file uses  
**Why Created**: This separates the "what to test" (tests folder) from "how to test" (resources folder). Makes the code organized and reusable.

---

#### 📄 **resources/imdb_keywords.robot**
**Purpose**: Contains all the instructions (keywords) for scraping IMDb  
**Why Created**: Instead of putting everything in the test file, we create reusable keywords that can be called multiple times or by different tests.

**What It Contains** (4 main keywords):
1. **Open IMDb Top Rated Movies Page** - Opens browser, goes to IMDb website, closes popup
2. **Get Top 50 Movies Data** - Reads all 50 movie elements from the page
3. **Save Movies To CSV** - Writes the movie data to a CSV file
4. **Close Browser Window** - Closes the browser cleanly

**Why This Structure**:
- Makes code reusable
- Easy to maintain - if something breaks, you know exactly where to fix it
- Can be imported by multiple test files
- Follows Robot Framework best practices

---

#### 📄 **resources/MovieExtractorLibrary.py**
**Purpose**: Python library that extracts structured data from movie text  
**Why Created**: Robot Framework has limitations when parsing complex text with special characters. Python is better at text extraction, so we created a custom library.

**What It Does**:
- Takes raw movie text from the webpage (messy format)
- Cleans it up and extracts: rank, title, year, rating, OTT platform
- Returns organized data as a dictionary (key-value pairs)
- Handles errors gracefully

**Why It Exists**:
- Avoids Robot Framework's string escaping issues
- Provides reliable text parsing with Python's native functions
- Acts as a bridge between messy webpage data and clean structured data

**How It Works**:
```
Raw webpage text → MovieExtractorLibrary.py → Clean movie dictionary
```

---

### 📁 **output/** Folder
**Purpose**: Stores results and generated files  
**Why Created**: Keeps all output/generated files in one place separate from code and configuration.

---

#### 📄 **output/imdb_top_50.csv**
**Purpose**: The final result - a spreadsheet file with all 50 movies  
**Why Created**: User needs the data in an easy-to-read format that works with Excel, Google Sheets, or any database.

**What It Contains**:
- Header row: Rank, Title, Year, Rating, OTT
- 50 data rows with movie information
- One movie per line
- Special characters (quotes) properly escaped

**Format Example**:
```csv
Rank,Title,Year,Rating,OTT
1,"The Shawshank Redemption",1994,9.3,"N/A"
2,"The Godfather",1972,9.2,"N/A"
```

**Why This File**:
- Universal format (works on Mac, Windows, Linux)
- Compatible with Excel, databases, and Python
- Human-readable and easy to share
- Can be imported into analytics tools

---

### 📄 **requirements.txt**
**Purpose**: Lists all Python packages/libraries needed to run this project  
**Why Created**: Different computers have different Python setups. This file ensures everyone installs the exact same versions.

**What It Contains**:
- `robotframework==7.0` - The automation framework
- `robotframework-browser` - Browser automation with Playwright
- `playwright` - The actual browser driver

**Why It Exists**:
- Reproducibility - same versions everywhere
- Easy installation - just run `pip install -r requirements.txt`
- Prevents version conflicts
- Makes the project portable

---

### 📄 **robot.yaml**
**Purpose**: Configuration file for Robot Framework  
**Why Created**: Tells Robot Framework where to find test files, resource files, and how to run them.

**What It Contains**:
- Path to tests folder
- Path to resources folder (so libraries can be found)
- Default settings for running tests

**Why It Exists**:
- Centralizes all configuration in one place
- Robot Framework reads this automatically
- Avoids passing command-line arguments every time
- Makes setup cleaner and more professional

---

### 📄 **venv/** Folder (Hidden initially)
**Purpose**: Virtual Python environment  
**Why Created**: Isolates this project's Python packages from other projects on your computer.

**What It Contains**:
- Independent Python installation
- All installed packages (robotframework, playwright, etc.)

**Why It Exists**:
- Prevents conflicts with other Python projects
- Each project has its own version of packages
- Easy to delete entire project without affecting system
- Standard practice in Python development

---

### 📄 **.gitignore** (if present)
**Purpose**: Tells Git which files to ignore when uploading to GitHub  
**Why Created**: Some files are temporary or personal (like venv folder, output files). We don't want to upload these.

**What It Excludes**:
- `venv/` - Too large, each system installs its own
- `output/` - Test results, not needed in repository
- `__pycache__/` - Python cache files
- `.pyc` files - Compiled Python files

---

## Project Architecture Summary

```
Project Root
│
├── tests/                              ← WHERE TO TEST
│   └── imdb_scraping_test.robot        ← Main test (entry point)
│
├── resources/                          ← HOW TO TEST
│   ├── imdb_keywords.robot             ← Steps/instructions
│   └── MovieExtractorLibrary.py        ← Data extraction helper
│
├── output/                             ← RESULTS GO HERE
│   └── imdb_top_50.csv                 ← Final CSV file
│
├── venv/                               ← Python environment
│
├── requirements.txt                    ← Package list
├── robot.yaml                          ← Configuration
└── README.md                           ← This file
```

**How They Work Together**:
1. You run the test file (`tests/imdb_scraping_test.robot`)
2. Robot Framework reads `robot.yaml` to find resources
3. Test file calls keywords from `resources/imdb_keywords.robot`
4. Keywords use the Python library from `resources/MovieExtractorLibrary.py`
5. Results are saved to `output/imdb_top_50.csv`
6. All Python packages needed are listed in `requirements.txt`

## Advanced Commands

Run just one test:
```bash
robot --test "Collect IMDb Top 50 Movies" tests/imdb_scraping_test.robot
```

Save results to custom folder:
```bash
robot --outputdir ./my_results tests/imdb_scraping_test.robot
```

## Need Help?

- **Robot Framework Docs**: https://robotframework.org/
- **Browser Library Docs**: https://marketsquare.github.io/robotframework-browser/

## License

This project is for personal and educational use. Please respect IMDb's terms of service.

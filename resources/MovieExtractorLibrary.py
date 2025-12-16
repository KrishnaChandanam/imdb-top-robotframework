"""Robot Framework Library for extracting movie data from IMDb"""

import re


class MovieExtractorLibrary:
    """Library for extracting and processing IMDb movie data"""
    
    ROBOT_LIBRARY_SCOPE = 'GLOBAL'
    
    def extract_movie_data(self, text):
        """Extract movie info from IMDb list item text.
        
        Args:
            text: Raw text from li element
            
        Returns:
            Dictionary with rank, title, year, rating or None if can't extract
        """
        if not text or not isinstance(text, str):
            return None
        
        # Check if text starts with #
        if text[0] != '#':
            return None
        
        try:
            # Split by newlines
            lines = text.split('\n')
            if len(lines) < 2:
                return None
            
            # Extract rank from first line (remove #)
            rank_str = lines[0].lstrip('#').strip()
            rank_match = re.match(r'(\d+)', rank_str)
            if not rank_match:
                return None
            rank = rank_match.group(1)
            
            # Extract title from second line
            title = lines[1].strip()
            if not title:
                return None
            
            # Extract year - find first 4-digit number after title
            year_match = re.search(r'(\d{4})', text)
            year = year_match.group(1) if year_match else 'N/A'
            
            # Extract rating - digit(s).digit(s) format
            rating_match = re.search(r'(\d+\.\d+)', text)
            rating = rating_match.group(1) if rating_match else 'N/A'
            
            return {
                'rank': rank,
                'title': title,
                'year': year,
                'rating': rating,
                'ott': 'N/A'
            }
        except Exception as e:
            return None

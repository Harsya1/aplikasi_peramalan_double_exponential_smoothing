#!/usr/bin/env python3
import json
import random
from datetime import datetime, timedelta

def analyze_dataset():
    """Analyze the coffee sales dataset for missing or empty Date fields"""
    
    # Read the dataset
    with open('lib/dataset/coffe_sales_dataset.json', 'r') as f:
        data = json.load(f)
    
    print(f"Total records: {len(data)}")
    
    # Find records with missing or empty Date fields
    missing_dates = []
    empty_dates = []
    valid_dates = []
    
    for i, record in enumerate(data):
        if 'Date' not in record:
            missing_dates.append(i)
        elif record['Date'] is None or record['Date'] == "":
            empty_dates.append(i)
        else:
            valid_dates.append(record['Date'])
    
    print(f"Records with missing 'Date' field: {len(missing_dates)}")
    print(f"Records with empty/null 'Date' values: {len(empty_dates)}")
    print(f"Records with valid dates: {len(valid_dates)}")
    
    # Show some examples if there are missing/empty dates
    if missing_dates:
        print(f"\nFirst 5 records with missing 'Date' field:")
        for i in missing_dates[:5]:
            print(f"Record {i}: {data[i]}")
    
    if empty_dates:
        print(f"\nFirst 5 records with empty 'Date' values:")
        for i in empty_dates[:5]:
            print(f"Record {i}: {data[i]}")
    
    # Analyze date range if we have valid dates
    if valid_dates:
        valid_dates_set = sorted(set(valid_dates))
        print(f"\nDate range: {valid_dates_set[0]} to {valid_dates_set[-1]}")
        print(f"Unique dates: {len(valid_dates_set)}")
    
    return missing_dates, empty_dates, valid_dates

def generate_random_dates(start_date, end_date, count):
    """Generate random dates within the given range"""
    start = datetime.strptime(start_date, '%Y-%m-%d')
    end = datetime.strptime(end_date, '%Y-%m-%d')
    
    dates = []
    for _ in range(count):
        random_date = start + timedelta(days=random.randint(0, (end - start).days))
        dates.append(random_date.strftime('%Y-%m-%d'))
    
    return dates

def fix_missing_dates():
    """Fix missing or empty Date fields with random dates in the valid range"""
    
    missing_dates, empty_dates, valid_dates = analyze_dataset()
    
    if not missing_dates and not empty_dates:
        print("✅ No missing or empty Date fields found in the dataset!")
        return
    
    # Read the dataset again for modification
    with open('lib/dataset/coffe_sales_dataset.json', 'r') as f:
        data = json.load(f)
    
    # Get date range from valid dates
    if valid_dates:
        valid_dates_set = sorted(set(valid_dates))
        start_date = valid_dates_set[0]
        end_date = valid_dates_set[-1]
        
        # Generate random dates for missing entries
        total_missing = len(missing_dates) + len(empty_dates)
        random_dates = generate_random_dates(start_date, end_date, total_missing)
        
        print(f"\nGenerating {total_missing} random dates between {start_date} and {end_date}")
        
        # Fix missing Date fields
        for i, record_index in enumerate(missing_dates):
            data[record_index]['Date'] = random_dates[i]
            print(f"Added Date '{random_dates[i]}' to record {record_index}")
        
        # Fix empty Date fields
        offset = len(missing_dates)
        for i, record_index in enumerate(empty_dates):
            data[record_index]['Date'] = random_dates[offset + i]
            print(f"Fixed Date to '{random_dates[offset + i]}' for record {record_index}")
        
        # Write back to file
        with open('lib/dataset/coffe_sales_dataset.json', 'w') as f:
            json.dump(data, f, indent=4)
        
        print(f"\n✅ Dataset updated! Fixed {total_missing} records with missing/empty dates.")
    else:
        print("❌ No valid dates found to determine date range!")

if __name__ == "__main__":
    print("🔍 Analyzing Coffee Sales Dataset for Date Issues...")
    print("=" * 60)
    
    missing_dates, empty_dates, valid_dates = analyze_dataset()
    
    if missing_dates or empty_dates:
        print(f"\n🔧 Found {len(missing_dates) + len(empty_dates)} records with Date issues.")
        response = input("\nDo you want to fix these issues? (y/n): ")
        if response.lower() == 'y':
            fix_missing_dates()
    else:
        print("\n✅ Dataset looks good! All records have valid Date fields.")
#!/usr/bin/env python
"""Quick script to seed the database"""
import asyncio
import sys
import os

# Add apps/api to path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'apps', 'api'))

async def main():
    try:
        from app.seed import seed_database
        print("=" * 60)
        print("Seeding Database...")
        print("=" * 60)
        await seed_database()
        print("=" * 60)
        print("Database seeded successfully!")
        print("=" * 60)
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)

if __name__ == "__main__":
    asyncio.run(main())









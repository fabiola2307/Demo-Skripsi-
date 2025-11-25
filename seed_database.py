"""
Database seeding script for RaporKu
Creates initial admin user and sample data
"""
import asyncio
import sys
from pathlib import Path

# Add the API directory to the path
sys.path.insert(0, str(Path(__file__).parent / "apps" / "api"))

from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select
from datetime import datetime, date

from app.core.database import AsyncSessionLocal
from app.models import User, Student, Class, Subject, ClassSubject, UserRole
from app.core.security import get_password_hash


async def seed_database():
    async with AsyncSessionLocal() as db:
        try:
            # Check if admin already exists
            result = await db.execute(select(User).where(User.email == "admin@sdn-tumaluntung.sch.id"))
            existing_admin = result.scalar_one_or_none()
            
            if existing_admin:
                print("[OK] Admin user already exists")
            else:
                # Create admin user
                admin = User(
                    name="Admin Sistem",
                    email="admin@sdn-tumaluntung.sch.id",
                    password_hash=get_password_hash("admin123"),
                    role=UserRole.ADMIN,
                    active=True
                )
                db.add(admin)
                print("[OK] Created admin user")
            
            # Create other users
            users_to_create = [
                {
                    "name": "Dr. Budi Santoso",
                    "email": "kepsek@sdn-tumaluntung.sch.id",
                    "password": "kepsek123",
                    "role": UserRole.KEPSEK
                },
                {
                    "name": "Siti Nurhaliza",
                    "email": "walikelas@sdn-tumaluntung.sch.id",
                    "password": "wali123",
                    "role": UserRole.WALIKELAS
                },
                {
                    "name": "Wini Pesik",
                    "email": "wini@sdn-tumaluntung.sch.id",
                    "password": "guru123",
                    "role": UserRole.GURUMAPEL
                },
                {
                    "name": "Gerry Runtu",
                    "email": "gerry@sdn-tumaluntung.sch.id",
                    "password": "kepsek123",
                    "role": UserRole.KEPSEK
                }
            ]
            
            for user_data in users_to_create:
                result = await db.execute(select(User).where(User.email == user_data["email"]))
                existing = result.scalar_one_or_none()
                
                if not existing:
                    user = User(
                        name=user_data["name"],
                        email=user_data["email"],
                        password_hash=get_password_hash(user_data["password"]),
                        role=user_data["role"],
                        active=True
                    )
                    db.add(user)
                    print(f"[OK] Created user: {user_data['name']}")
            
            # Create sample students
            students_to_create = [
                {"nis": "1090134109304", "name": "Fabiola Pangaila", "dob": "2004-12-25"},
                {"nis": "2024002", "name": "Park Jimin", "dob": "2008-05-22"},
                {"nis": "2024003", "name": "Taehyung", "dob": "2008-07-10"},
                {"nis": "2024004", "name": "Kim Nam Jun", "dob": "2008-04-15"},
                {"nis": "2024005", "name": "Jungkook", "dob": "2008-09-01"},
            ]
            
            for student_data in students_to_create:
                result = await db.execute(select(Student).where(Student.nis == student_data["nis"]))
                existing = result.scalar_one_or_none()
                
                if not existing:
                    student = Student(
                        nis=student_data["nis"],
                        name=student_data["name"],
                        dob=datetime.strptime(student_data["dob"], "%Y-%m-%d").date()
                    )
                    db.add(student)
                    print(f"[OK] Created student: {student_data['name']}")
            
            # Create sample classes
            classes_to_create = [
                {"name": "Kelas 1", "grade_level": 1},
                {"name": "Kelas 2", "grade_level": 2},
                {"name": "Kelas 3", "grade_level": 3},
                {"name": "Kelas 4", "grade_level": 4},
                {"name": "Kelas 5", "grade_level": 5},
            ]
            
            for class_data in classes_to_create:
                result = await db.execute(select(Class).where(Class.name == class_data["name"]))
                existing = result.scalar_one_or_none()
                
                if not existing:
                    class_obj = Class(
                        name=class_data["name"],
                        grade_level=class_data["grade_level"]
                    )
                    db.add(class_obj)
                    print(f"[OK] Created class: {class_data['name']}")
            
            # Create sample subjects
            subjects_to_create = [
                "Matematika",
                "Bahasa Indonesia",
                "Bahasa Inggris",
                "IPA",
                "IPS",
                "Pendidikan Agama",
                "PKn",
                "PJOK",
                "Seni Budaya"
            ]
            
            for subject_name in subjects_to_create:
                result = await db.execute(select(Subject).where(Subject.name == subject_name))
                existing = result.scalar_one_or_none()
                
                if not existing:
                    subject = Subject(name=subject_name)
                    db.add(subject)
                    print(f"[OK] Created subject: {subject_name}")
            
            await db.commit()
            print("\n" + "="*50)
            print("SUCCESS: Database seeded successfully!")
            print("="*50)
            print("\nLogin credentials:")
            print("  Admin:     admin@sdn-tumaluntung.sch.id / admin123")
            print("  Kepsek:    kepsek@sdn-tumaluntung.sch.id / kepsek123")
            print("  Wali:      walikelas@sdn-tumaluntung.sch.id / wali123")
            print("  Guru:      wini@sdn-tumaluntung.sch.id / guru123")
            print("\nAccess the app at: http://localhost:5173")
            
        except Exception as e:
            await db.rollback()
            print(f"\nERROR: Error seeding database: {e}")
            import traceback
            traceback.print_exc()
            raise


if __name__ == "__main__":
    print("="*50)
    print(" Seeding Database")
    print("="*50)
    print()
    asyncio.run(seed_database())


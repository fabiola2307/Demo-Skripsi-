# SISTEM INFORMASI MANAJEMEN PENILAIAN SISWA
# SD NEGERI TUMALUNTUNG

Sistem Informasi Manajemen Penilaian Siswa SD Negeri Tumaluntung adalah platform digital yang dibangun dengan teknologi modern untuk memudahkan pengelolaan data siswa, penilaian, dan pembuatan rapor di SD Negeri Tumaluntung.

## 🚀 Fitur Utama

### 👥 Manajemen Pengguna
- **Multi-role system**: Admin, Kepala Sekolah, Wali Kelas, Guru Mata Pelajaran, Orang Tua
- **Role-based access control**: Setiap pengguna memiliki akses sesuai peran
- **Autentikasi JWT**: Keamanan tinggi dengan token-based authentication

### 👨‍🎓 Manajemen Siswa
- **CRUD lengkap**: Tambah, edit, hapus, dan lihat data siswa
- **Data lengkap**: NIS, nama, tanggal lahir, data orang tua
- **Pencarian dan filter**: Mudah menemukan data siswa

### 🏫 Manajemen Kelas & Mata Pelajaran
- **Data kelas**: Kelola kelas dengan wali kelas
- **Mata pelajaran**: Daftar mata pelajaran sekolah
- **Mapping guru**: Penugasan guru ke mata pelajaran per kelas

### 📊 Sistem Penilaian
- **3 jenis penilaian**: Diagnostik, Formatif, Sumatif
- **Input nilai**: Bulk input dan individual input
- **Bobot penilaian**: Konfigurasi bobot per jenis penilaian
- **Kategori nilai**: A, B, C berdasarkan skor

### 🌟 P5 (Projek Penguatan Profil Pelajar Pancasila)
- **6 dimensi P5**: Iman, Kritis, Kreatif, Mandiri, Gotong Royong, Kebinekaan
- **Narasi per dimensi**: Penilaian naratif untuk setiap dimensi
- **Proyek P5**: Manajemen proyek dan penilaian

### 📅 Sistem Absensi
- **4 status**: Hadir, Sakit, Izin, Alpha
- **Bulk input**: Input absensi untuk seluruh kelas
- **Rekap absensi**: Laporan kehadiran per periode

### 📋 Generator Rapor
- **Auto-generate**: Generate rapor berdasarkan data penilaian
- **Nilai final**: Perhitungan otomatis berdasarkan bobot
- **Narasi CP**: Deskripsi capaian pembelajaran
- **P5 narratives**: Integrasi penilaian P5
- **Rekap absensi**: Ringkasan kehadiran
- **E-signature**: Tanda tangan digital wali kelas dan kepala sekolah
- **PDF export**: Export rapor ke PDF dengan template profesional

## 🛠️ Teknologi

### Backend
- **FastAPI**: Framework web modern dan cepat
- **SQLAlchemy 2.x**: ORM dengan async support
- **MySQL 8.0**: Database relasional yang powerful
- **Alembic**: Database migration
- **Pydantic v2**: Data validation dan serialization
- **JWT**: Authentication dan authorization
- **WeasyPrint**: PDF generation

### Frontend
- **React 18**: Library UI modern
- **TypeScript**: Type safety
- **Vite**: Build tool yang cepat
- **React Router**: Client-side routing
- **React Query**: Data fetching dan caching
- **React Hook Form**: Form management
- **Zod**: Schema validation
- **TailwindCSS**: Utility-first CSS framework
- **Lucide React**: Icon library

### DevOps
- **Docker**: Containerization
- **Docker Compose**: Multi-container orchestration
- **GitHub Actions**: CI/CD pipeline
- **ESLint & Prettier**: Code quality dan formatting

## 📦 Struktur Proyek

```
sdn-tumaluntung/
├── apps/
│   ├── api/                    # Backend FastAPI
│   │   ├── app/
│   │   │   ├── core/          # Konfigurasi dan database
│   │   │   ├── models.py      # SQLAlchemy models
│   │   │   ├── schemas.py     # Pydantic schemas
│   │   │   ├── routers/       # API endpoints
│   │   │   └── services/      # Business logic
│   │   ├── alembic/           # Database migrations
│   │   └── requirements.txt
│   └── web/                    # Frontend React
│       ├── src/
│       │   ├── components/    # Reusable components
│       │   ├── pages/         # Page components
│       │   ├── lib/           # Utilities dan API
│       │   └── styles/        # CSS dan styling
│       └── package.json
├── docker-compose.yml          # Development environment
├── Makefile                    # Development commands
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Docker & Docker Compose
- Node.js 18+ (untuk development)
- Python 3.11+ (untuk development)

### 1. Clone Repository
```bash
git clone <repository-url>
cd sdn-tumaluntung
```

### 2. Setup Environment
```bash
# Copy environment files
cp apps/web/.env.example apps/web/.env.local
cp apps/api/.env.example apps/api/.env

# Edit environment variables sesuai kebutuhan
```

### 3. Start Development Environment
```bash
# Start semua services
make setup

# Atau manual
docker compose up -d db
cd apps/api && pip install -r requirements.txt
cd apps/web && pnpm install
```

### 4. Database Setup
```bash
# Run migrations
cd apps/api
alembic upgrade head

# Seed database dengan data sample
make seed
```

### 5. Start Development Servers
```bash
# Backend (port 8000)
cd apps/api
uvicorn app.main:app --reload

# Frontend (port 5173)
cd apps/web
pnpm dev
```

### 6. Akses Aplikasi
- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

## 👤 Akun Demo

Setelah seeding database, gunakan akun berikut untuk login:

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@sdn-tumaluntung.sch.id | admin123 |
| Kepala Sekolah (Gerry Runtu) | gerry@sdn-tumaluntung.sch.id | kepsek123 |
| Wali Kelas (Siti Nurhaliza) | walikelas@sdn-tumaluntung.sch.id | wali123 |
| Guru Mapel (Wini Pesik) | wini@sdn-tumaluntung.sch.id | guru123 |
| Orang Tua | orangtua@sdn-tumaluntung.sch.id | ortu123 |

## 📋 Available Commands

### Development
```bash
make dev          # Start development environment
make build        # Build all applications
make test         # Run all tests
make lint         # Run linters
make format       # Format code
```

### Database
```bash
make seed         # Seed database dengan sample data
make migrate      # Run database migrations
```

### Docker
```bash
make clean        # Clean up containers dan volumes
make prod         # Start production environment
```

## 🔧 Konfigurasi

### Environment Variables

#### Backend (.env)
```env
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/sdn_tumaluntung
SECRET_KEY=your-secret-key-change-in-production
CORS_ORIGINS=http://localhost:5173,http://localhost:3000
SCHOOL_NAME=SD Negeri Tumaluntung
SCHOOL_ADDRESS=Tumaluntung, Sulawesi Utara
SCHOOL_PHONE=(0431) XXX-XXXX
```

#### Frontend (.env.local)
```env
VITE_API_URL=http://localhost:8000
```

## 📊 Data Sample

Setelah seeding, sistem akan memiliki:
- **30 siswa** dengan data lengkap
- **3 kelas** (X IPA 1, X IPA 2, XI IPA 1)
- **12 mata pelajaran** standar SMA
- **Sample assessments** dengan nilai
- **P5 projects** dan assessments
- **Attendance records** untuk Juli 2024
- **Sample report cards** yang sudah final

## 🏗️ Arsitektur

### Backend Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   FastAPI App   │────│   SQLAlchemy    │────│   PostgreSQL    │
│   (REST API)    │    │   (ORM)         │    │   (Database)    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │
         │
┌─────────────────┐    ┌─────────────────┐
│   JWT Auth      │    │   WeasyPrint    │
│   (Security)    │    │   (PDF Gen)     │
└─────────────────┘    └─────────────────┘
```

### Frontend Architecture
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   React App     │────│   React Query   │────│   FastAPI       │
│   (UI Layer)    │    │   (Data Layer)  │    │   (Backend)     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │
         │
┌─────────────────┐    ┌─────────────────┐
│   React Router  │    │   TailwindCSS   │
│   (Navigation)  │    │   (Styling)     │
└─────────────────┘    └─────────────────┘
```

## 🔒 Security Features

- **JWT Authentication**: Secure token-based auth
- **Role-based Access Control**: Granular permissions
- **Password Hashing**: bcrypt for password security
- **CORS Protection**: Configured for production
- **Input Validation**: Pydantic schemas for data validation
- **SQL Injection Protection**: SQLAlchemy ORM protection

## 📈 Performance

- **Async/Await**: Non-blocking I/O operations
- **Database Indexing**: Optimized queries
- **React Query Caching**: Client-side data caching
- **Virtualized Tables**: Efficient large data rendering
- **Lazy Loading**: Code splitting for better performance

## 🧪 Testing

```bash
# Backend tests
cd apps/api
pytest

# Frontend tests
cd apps/web
pnpm test

# All tests
make test
```

## 📝 API Documentation

API documentation tersedia di:
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## 🚀 Deployment

### Production Setup
```bash
# Build production images
docker compose -f docker-compose.prod.yml build

# Start production environment
make prod
```

### Environment Variables untuk Production
Pastikan untuk mengubah:
- `SECRET_KEY` menjadi key yang aman
- `DATABASE_URL` ke production database
- `CORS_ORIGINS` ke domain production
- `SCHOOL_NAME`, `SCHOOL_ADDRESS`, `SCHOOL_PHONE` sesuai sekolah

## 🤝 Contributing

1. Fork repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

## 📞 Support

Untuk pertanyaan dan dukungan:
- **Email**: admin@sdn-tumaluntung.sch.id
- **Issues**: GitHub Issues
- **Documentation**: README.md

## 🎯 Roadmap

### Phase 1 (Current)
- ✅ Core CRUD operations
- ✅ Authentication & Authorization
- ✅ Basic UI/UX
- ✅ PDF generation

### Phase 2 (Next)
- 🔄 Advanced reporting features
- 🔄 Bulk import/export
- 🔄 Mobile responsive improvements
- 🔄 Real-time notifications

### Phase 3 (Future)
- 📋 Advanced analytics
- 📋 Integration with external systems
- 📋 Mobile app
- 📋 Multi-school support

---

**Sistem Informasi Manajemen Penilaian Siswa SD Negeri Tumaluntung** - Memudahkan pengelolaan penilaian dan rapor digital! 🎓

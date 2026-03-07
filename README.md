# EnergyStaff
<div align="center" markdown>
  <img src="docs/assets/logos/project_logo.png" alt="EnergyStaff - Job board platform for students and young professionals" width="168" />
</div>
<div align="center" markdown>
  <strong>ENERGY//STAFF</strong>
  <br>
  <br>
  Job board platform for students and young professionals

  🌏 English | [**Русский**](#ru-функции)
</div>

## [EN] Features

- User authentication (applicants, employers, institutions employees)
- Vacancy management for employers
- Resume management for applicants
- Company profiles
- Job negotiations
- Applicants recommendations
- Recommendations management for institutions
- Platform administration

## Tech Stack

### Backend
![Python](https://img.shields.io/badge/python-3.13-3776AB?style=flat&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat&logo=fastapi&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-CC2927?style=flat&logo=sqlalchemy&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat&logo=postgresql&logoColor=white)
![Alembic](https://img.shields.io/badge/Alembic-404040?style=flat&logo=alembic&logoColor=white)
![Uvicorn](https://img.shields.io/badge/Uvicorn-499848?style=flat&logo=uvicorn&logoColor=white)

### Frontend
![Vue.js](https://img.shields.io/badge/Vue.js-4FC08D?style=flat&logo=vuedotjs&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-646CFF?style=flat&logo=vite&logoColor=white)
![Pinia](https://img.shields.io/badge/Pinia-FFD859?style=flat&logo=pinia&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=flat&logo=bootstrap&logoColor=white)
![Axios](https://img.shields.io/badge/Axios-5A29E4?style=flat&logo=axios&logoColor=white)

### DevOps
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=flat&logo=nginx&logoColor=white)
![pgAdmin](https://img.shields.io/badge/pgAdmin-336791?style=flat&logo=postgresql&logoColor=white)

## Prerequisites

- Docker
- Docker Compose
- Python 3.13+ (for local development)
- Node.js 18+ (for local development)

## Launch Instructions

### Development

1. Set up compose environment variables (root folder):

```bash
cp .env.example .env
```

**Warning! This is an example file! Using the default data is not recommended!**

2. Build and start all services:

```bash
docker-compose -f docker-compose.dev.yml up --build
```

3. Run inititalization script

If the project is being launched for the first time (the database does not have locations, educational institutions or catalogs) run inititalization script to create basic data:

```bash
./init.sh
```

4. Wait for services start and access the application:
   - Frontend: http://localhost
   - API: http://localhost/api
   - PGAdmin: http://localhost:5050

5. Log in or Sign up

Log in to the administrator account using the username and password from .env or create new account(s) for full app testing.

### Production

For production create a different compose file without pgAdmin service and nginx configuration with other env. This may require [**firewall**](https://docs.docker.com/engine/network/packet-filtering-firewalls/) and target server configuration.

```bash
docker-compose -f docker-compose.prod.yml up --build
```

### Local Development (Without Docker)

#### Backend

1. Navigate to the server directory:

```bash
cd server
```

2. Install dependencies:

```bash
poetry install
```

3. Set up environment variables (inside server folder):

```bash
cp .env.example .env
```

**Warning! This is an example file! Using the default data is not recommended!**

4. Launch PostgreSQL

5. Run database migrations:

```bash
alembic upgrade head
```

6. Start the server:

```bash
uvicorn src.main:app --reload
```

#### Frontend

1. Navigate to the client directory:

```bash
cd client
```

2. Install dependencies:

```bash
npm install
```

3. Start the development server:

```bash
npm run dev
```

## Project Structure

```
EnergyStaff/
├── client/                      # Vue.js frontend
│   ├── src/
│   │   ├── assets/
│   │   ├── views/               # Page components
│   │   ├── components/          # Reusable components
│   │   ├── composables/         # Reusable JS components
│   │   ├── services/            # API services
│   │   └── stores/              # Pinia stores
│   ├── Dockerfile               # Development Dockerfile
│   ├── package.json
│   └── run_client_dev.sh        # Development client run script
├── server/                      # FastAPI backend
│   ├── src/
│   │   ├── auth/                # Authentication API logic and configs
│   │   ├── users/               # User API, models and schemas
│   │   ├── vacancies/           # Vacancy API, models and schemas
│   │   ├── companies/           # Company API, models and schemas
│   │   ├── core/
│   │   │   ├── dto/             # DTO
│   │   │   ├── repositories/    # Data access logic
│   │   │   ├── schemas/         # Common schemas
│   │   │   └── services/        # Business logic
│   │   ├── resume/              # Resume API, models and schemas
│   │   ├── tools/               # Tools API, models and schemas
│   │   ├── negotiations/        # Job negotiations API, models and schemas
│   │   └── recommendations/     # Recommendations API, models and schemas
│   ├── migrations/              # Alembic migrations
│   ├── tests/                   # Backend tests
│   ├── .env                     # Backend variables
│   └── pyproject.toml
├── init/                     # Files for first project run
├── scripts/                     # Some useful scripts
├── .env                         # Production Docker Compose variables
├── docker-compose.dev.yml       # Development Docker Compose
├── docker-compose.prod.yml
└── nginx-dev.conf               # Develompent Nginx config
```

## Documentation

More detailed documentation is available in ./docs/ ([EN](docs/en-en/) | [RU](docs/ru-ru/)).

## License

[MIT](LICENSE)

## [RU] Функции

- Аутентификация (соискатели, работодатели, работники образовательных учреждений)
- Управление вакансиями для работодателей
- Управление резюме для соискателей
- Профили компаний
- Отклики и отказы на вакансии
- Рекомендации от образовательных учреждений
- Управление рекомендациями для РОУ
- Администрирование платформы

## Стек технологий

### Backend (Серверная часть, БД, API)
![Python](https://img.shields.io/badge/python-3.13-3776AB?style=flat&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat&logo=fastapi&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-CC2927?style=flat&logo=sqlalchemy&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat&logo=postgresql&logoColor=white)
![Alembic](https://img.shields.io/badge/Alembic-404040?style=flat&logo=alembic&logoColor=white)

### Frontend (Клиентская часть)
![Vue.js](https://img.shields.io/badge/Vue.js-4FC08D?style=flat&logo=vuedotjs&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-646CFF?style=flat&logo=vite&logoColor=white)
![Pinia](https://img.shields.io/badge/Pinia-FFD859?style=flat&logo=pinia&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=flat&logo=bootstrap&logoColor=white)
![Axios](https://img.shields.io/badge/Axios-5A29E4?style=flat&logo=axios&logoColor=white)

### DevOps
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=flat&logo=nginx&logoColor=white)
![pgAdmin](https://img.shields.io/badge/pgAdmin-336791?style=flat&logo=postgresql&logoColor=white)

## Требования

- Docker
- Docker Compose
- Python 3.13+ (для локальной разработки)
- Node.js 18+ (для локальной разработки)

## Инструкция по развёртыванию

### Разработка

1. Установить переменные среды для compose (корень проекта):

```bash
cp .env.example .env
```

**Внимание, это файл-пример! Использование данных по умолчанию не рекомендуется!**

2. Запуск сервисов:

```bash
docker-compose -f docker-compose.dev.yml up --build
```

3. Инициализация проекта

Если проект запускается впервые (БД не имеет справочников, городв или ОУ), то необходим запсук скрипта для заполнения БД начальными данными:

```bash
./init.sh
```

4. После запуска всех сервисов и инициализации, получить доступ к приложению:
   - Клиентская часть: http://localhost
   - API: http://localhost/api
   - pgAdmin: http://localhost:5050

5. Войти в учётную запись или зарегистрировать новую

Войдите в учетную запись администратора, используя имя пользователя и пароль из файла .env, или создайте новые учетные записи для полного тестирования приложения.

### Продакшн

Для производственной среды создайте отдельный файл compose без службы pgAdmin и с другой конфигурацией nginx. Это может потребовать настройки [**брандмауэра**](https://docs.docker.com/engine/network/packet-filtering-firewalls/) и целевого сервера.

```bash
docker-compose -f docker-compose.prod.yml up --build
```

### Локальная разработка (без Docker)

#### Backend

1. Перейти в директорию с сервером:

```bash
cd server
```

2. Установить зависимости:

```bash
poetry install
```

3. Установить переменные среды (внутри директори с сервером):

```bash
cp .env.example .env
```

**Внимание, это файл-пример! Использование данных по умолчанию не рекомендуется!**

4. Запустить Postgres тем или иным способом

5. Запустить миграции:

```bash
alembic upgrade head
```

6. Запустить сервер:

```bash
uvicorn src.main:app --reload
```

#### Frontend

1. Перейти в директорию с клиентом:

```bash
cd client
```

2. Установить зависимости:

```bash
npm install
```

3. Запустить сервер:

```bash
npm run dev
```

## Структура проекта

```
EnergyStaff/
├── client/                      # Vue.js - клиентская часть
│   ├── src/
│   │   ├── assets/
│   │   ├── views/               # Страницы
│   │   ├── components/          # Компоненты
│   │   ├── composables/         # Переиспользуемые JS-модули
│   │   ├── services/            # Сервисы для работы с API
│   │   └── stores/              # Хранилища Pinia
│   ├── Dockerfile               # Dockerfile для разработки
│   ├── package.json
│   └── run_client_dev.sh        # Скрипт для запуска клиента на время разработки
├── server/                      # FastAPI - серверная часть
│   ├── src/
│   │   ├── auth/                # Логика API аутентификации и конфигруации
│   │   ├── users/               # API пользователей, модели и схемы
│   │   ├── vacancies/           # API вакансий, модели и схемы
│   │   ├── companies/           # API компаний, модели и схемы
│   │   ├── core/
│   │   │   ├── dto/             # DTO
│   │   │   ├── repositories/    # Логика работы с данными
│   │   │   ├── schemas/         # Общие схемы
│   │   │   └── services/        # Бизнес-логика
│   │   ├── resume/              # API резюме, модели и схемы
│   │   ├── tools/               # API инструментов, модели и схемы
│   │   ├── negotiations/        # API переговоров, модели и схемы
│   │   └── recommendations/     # API рекомендаций, модели и схемы
│   ├── migrations/              # Миграции Alembic
│   ├── tests/                   # Модульные тесты
│   ├── .env                     # Переменные среды серверной части
│   └── pyproject.toml
├── init/                        # Файлы для первого запуска
├── scripts/                     # Полезные скрипты
├── .env                         # Переменные среды для Docker Compose
├── docker-compose.dev.yml       # Docker Compose файл для разработки
├── docker-compose.prod.yml
└── nginx-dev.conf               # Конфигурация Nginx для разработки
```

## Документация

Более подробная документация доступна в ./docs/ ([EN](docs/en-en/) | [RU](docs/ru-ru/)).

## Лицензия

[MIT](LICENSE)
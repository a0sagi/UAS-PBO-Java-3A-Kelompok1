# Pet Care & Pet Hotel

## Identitas Kelompok

| Nama | NIM |
|---|---|
| Emira Dahilvis | 2510631250058 |
| Nazwa Cindy Cantika | 2510631250001 |

**Tema:** Sistem Informasi Pet Care & Pet Hotel

## Deskripsi Aplikasi

Pet Care & Pet Hotel adalah aplikasi desktop berbasis Java Swing untuk mencatat data pemilik, hewan peliharaan, serta pemesanan layanan perawatan dan penitipan. Aplikasi dirancang untuk mendukung pencarian pemesanan, perubahan status layanan, proses check-out, pembuatan tagihan, serta penyimpanan data dalam memori atau database MySQL.

Fitur yang tersedia dalam rancangan aplikasi meliputi:

- Pendaftaran data pemilik dan hewan
- Pemesanan layanan Grooming, Boarding, dan Full Service
- Pencarian dan pengelolaan pemesanan
- Pembaruan status Check-In, Sedang Dirawat, dan Siap Check-Out
- Perhitungan tagihan dan pelunasan
- Penyimpanan data MySQL dengan JDBC

## Kebutuhan Sistem

| Komponen | Versi/Keterangan |
|---|---|
| Sistem operasi | Windows 10 atau Windows 11 |
| Bahasa | Java |
| JDK | JDK 17 |
| GUI | Java Swing dan FlatLaf 3.8 |
| DBMS | MySQL melalui XAMPP |
| JDBC | MySQL Connector/J 8.4.0 |
| Port MySQL | 3306 |

Pastikan file driver `lib\mysql-connector-j-8.4.0.jar` tersedia sebelum menjalankan mode database.

## Persiapan Database

1. Jalankan **Apache** dan **MySQL** dari XAMPP Control Panel.
2. Buka `http://localhost/phpmyadmin`.
3. Buka tab **SQL**.
4. Salin seluruh isi `sql/schema.sql`, lalu jalankan menggunakan **Go**.
5. Pastikan database `petcare_db` beserta tabel `layanan`, `pemilik`, `hewan`, `bookings`, dan `invoices` telah dibuat.

Konfigurasi koneksi database saat ini menggunakan:

```text
URL: jdbc:mysql://localhost:3306/petcare_db
User: root
Password: (kosong)
```

Jika akun MySQL menggunakan kata sandi, ubah konstanta `PASSWORD` pada `src/database/DatabaseConnection.java`.

## Cara Menjalankan Program

### 1. Memastikan JDK 17 tersedia

Buka Command Prompt, lalu jalankan:

```cmd
java -version
javac -version
```

Jika `javac` tidak dikenali, tambahkan folder `bin` JDK 17 ke variabel lingkungan `PATH`.

### 2. Masuk ke folder proyek

```cmd
cd /d "C:\Users\Nama Kamu\OneDrive\Documents\Kuliah\SEMESTER 3\PBO\pet-care-and-hotel"
```

Sesuaikan path tersebut dengan lokasi folder proyek pada komputer.

### 3. Kompilasi program

```cmd
if not exist out mkdir out
javac --release 17 -encoding UTF-8 -cp "lib\*" -sourcepath src -d out src\Main.java
```

### 4. Menjalankan aplikasi

Jalankan demo konsol:

```cmd
java -cp out Main --demo
```

Jalankan GUI dengan data sementara pada memori:

```cmd
java -cp "out;lib\*" Main
```

Jalankan GUI dengan MySQL:

```cmd
java -cp "out;lib\*" Main --db
```

Di Visual Studio Code, proyek juga dapat dijalankan melalui konfigurasi **Jalankan Pet Care (GUI)** atau **Jalankan Pet Care (GUI + MySQL)** pada menu Run and Debug.

## Membuat Paket Runnable JAR

Jalankan PowerShell dari folder proyek:

```powershell
.\scripts\build-release.ps1
```

Paket siap distribusi dibuat di `build\release\PetCarePetHotel.zip`. Ekstrak ZIP,
lalu jalankan dari folder `PetCarePetHotel` (folder `lib` harus tetap berada di
samping JAR):

```cmd
java -jar PetCarePetHotel.jar
```

Jalankan dengan database MySQL menggunakan `java -jar PetCarePetHotel.jar --db`.
Paket juga menyertakan `schema.sql` dan petunjuk di `README.txt`. GitHub Actions
secara otomatis membangun paket dan melampirkannya pada GitHub Release ketika tag
dengan awalan `v` didorong, misalnya `v1.0.0`.

## Status Pengembangan

Kode sumber dikompilasi untuk Java 17. Gunakan perintah build di atas untuk
membuat paket JAR runnable dan dependensi pendukungnya.

Rincian masalah dan rencana perbaikan tersedia pada [dokumentasi program](./dokumentasi-program.md). Panduan persiapan dan troubleshooting Windows tersedia pada [panduan pengguna](./panduan-user.md).

## Struktur Singkat Proyek

```text
src/
  Main.java
  controller/
  database/
  model/
  repository/
  service/
  view/
sql/
  schema.sql
lib/
  mysql-connector-j-8.4.0.jar
  flatlaf-3.8.jar
README.md
```

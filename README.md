# 🚗 Aplikasi Rental Mobil - Java NetBeans

Aplikasi Rental Mobil berbasis Java Swing dan MySQL menggunakan NetBeans IDE.

Aplikasi ini digunakan untuk:
- Input data mobil
- Menampilkan daftar mobil
- Transaksi penyewaan mobil
- Searching data mobil
- Edit dan delete data mobil

---

# 📌 Teknologi Yang Digunakan

- Java NetBeans
- Java Swing
- MySQL
- JDBC MySQL Connector

---

# 📂 Struktur Project

```text
rentalmobil/
│
├── koneksi.java
├── dashboard.java
├── Form_Mobil.java
├── Form_Sewa.java
├── ListMobil.java
├── RentalMobil.java
│
└── database/
    └── db_rentalmobil.sql
```

---

# 🗄️ Database

Nama database:

```sql
CREATE DATABASE db_rentalmobil;
```

---

# 📋 Tabel Database

## 1. Tabel Mobil

Digunakan untuk menyimpan data mobil.

| Field | Type |
|---|---|
| kode_mobil | varchar |
| nama_mobil | varchar |
| merk | varchar |
| harga_sewa | double |
| status | varchar |

---

## 2. Tabel Rental

Digunakan untuk menyimpan transaksi rental.

| Field | Type |
|---|---|
| no_rental | varchar |
| tanggal_sewa | varchar |
| nama_pelanggan | varchar |
| kode_mobil | varchar |
| tanggal_kembali | varchar |
| lama_sewa | int |
| total_bayar | double |

---

# ⚙️ Cara Install & Menjalankan

## 1. Clone Repository

```bash
git clone https://github.com/username/rentalmobil.git
```

---

## 2. Jalankan XAMPP

Aktifkan:
- Apache
- MySQL

---

## 3. Import Database

Buka:

```text
http://localhost/phpmyadmin
```

Lalu:
- Buat database `db_rentalmobil`
- Import file `db_rentalmobil.sql`

---

## 4. Tambahkan JDBC MySQL Connector

Tambahkan file mysql-connector-j ke:

```text
Libraries -> Add JAR/Folder
```

---

# 🔌 Koneksi Database

File:

```text
koneksi.java
```

Digunakan untuk menghubungkan aplikasi Java dengan MySQL.

### Konfigurasi:

```java
String url = "jdbc:mysql://localhost:3306/db_rentalmobil";
String user = "root";
String pass = "";
```

---

# 🖥️ Dashboard

File:

```text
dashboard.java
```

Menu utama aplikasi.

## Tombol Dashboard

| Tombol | Fungsi |
|---|---|
| FORM MOBIL | Membuka form input mobil |
| FORM SEWA | Membuka form penyewaan |
| LIST MOBIL | Membuka daftar mobil |
| RENTAL MOBIL | Membuka form rental |

---

# 🚘 Form Mobil

File:

```text
Form_Mobil.java
```

Digunakan untuk input data mobil.

## Field
- Kode Mobil
- Nama Mobil
- Merk
- Tarif / Hari
- Jumlah Unit

## Fungsi Tombol

### ➕ ADD
Membersihkan form dan memulai input data baru.

### 💾 SAVE
Menyimpan data mobil ke database MySQL.

### ❌ CANCEL
Menghapus isi field input.

### 🚪 CLOSE
Menutup form.

---

# 🧾 Form Sewa

File:

```text
Form_Sewa.java
```

Digunakan untuk transaksi penyewaan mobil.

## Field
- No Faktur
- Tanggal Sewa
- Nama Pelanggan
- Kode Mobil
- Jumlah Unit
- Tarif
- Tanggal Kembali
- Lama Sewa
- Jumlah Bayar

---

## Fungsi Tombol

### ➕ ADD
Membersihkan semua input.

### 💾 SAVE
Menyimpan transaksi rental ke database.

### ❌ CANCEL
Menghapus semua input.

### 🚪 CLOSE
Menutup form.

---

## 💰 Perhitungan Total Bayar

```java
double total = tarif * lamaSewa;
```

---

# 📑 List Mobil

File:

```text
ListMobil.java
```

Digunakan untuk:
- Menampilkan data mobil
- Searching data mobil
- Edit data mobil
- Delete data mobil

---

# 🔍 Searching Mobil

Searching menggunakan:

```java
KeyReleased
```

Saat user mengetik kode mobil:
- JTable otomatis memfilter data.

---

# ✏️ Edit Mobil

Tombol:

```text
EDIT
```

Digunakan untuk mengubah:
- Nama mobil
- Merk
- Tarif

---

# 🗑️ Delete Mobil

Tombol:

```text
DELETE
```

Digunakan untuk menghapus data mobil dari database.

---

# 📊 Fitur Aplikasi

## ✅ CRUD Mobil
- Tambah mobil
- Tampilkan mobil
- Edit mobil
- Hapus mobil

## ✅ Rental Mobil
- Input rental
- Hitung total bayar otomatis
- Simpan transaksi rental

## ✅ Searching
- Cari mobil realtime

## ✅ Dashboard
- Navigasi antar form

---

# ▶️ Cara Menggunakan Aplikasi

## Input Mobil
1. Jalankan aplikasi
2. Masuk Dashboard
3. Klik FORM MOBIL
4. Klik ADD
5. Isi data mobil
6. Klik SAVE

---

## Rental Mobil
1. Masuk Dashboard
2. Klik FORM SEWA
3. Klik ADD
4. Isi data rental
5. Klik SAVE

Total bayar otomatis dihitung berdasarkan:

```text
Tarif × Lama Sewa
```

---

## Melihat Daftar Mobil
1. Klik LIST MOBIL
2. Data mobil tampil otomatis di JTable

---

## Searching Mobil
1. Ketik kode mobil di textbox pencarian
2. Data otomatis difilter realtime

---

# 📌 Main Class

File:

```text
RentalMobil.java
```

Digunakan untuk menjalankan aplikasi.

Contoh:

```java
public class RentalMobil {

    public static void main(String[] args) {

        dashboard d = new dashboard();
        d.setVisible(true);

    }

}
```

---

# 👨‍💻 Author

Affari Rizky F

---

# 📜 License

Free to use for learning and academic purposes.


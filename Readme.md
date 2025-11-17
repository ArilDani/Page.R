# Dashboard Data Science – Shiny App

Aplikasi ini adalah **dashboard interaktif berbasis R Shiny** yang dirancang untuk menampilkan data, melakukan analisis deskriptif sederhana, serta menghasilkan visualisasi histogram secara interaktif.  
Dashboard ini cocok digunakan untuk pembelajaran dasar *data science*, eksplorasi data, dan demonstrasi penggunaan Shiny.

Aplikasi memiliki dua menu utama:

1. **Show Data** – Menampilkan dataset dalam tabel interaktif.  
2. **Data Science Analysis** – Menyediakan analisis deskriptif dan grafik interaktif.

# **reqirements**
- shiny
- shiny dashboard
- DT
- ggplot2
- plotly

---

# Fitur Aplikasi

## **1. Show Data**
- Menampilkan dataset dalam bentuk tabel interaktif.
- Tabel menggunakan package **DT**.
- Dilengkapi fitur sorting, searching, dan pagination.

## **2. Data Science Analysis**
Berisi dua tab utama:

### **TAB 1 – Analisis Deskriptif**
- Pengguna dapat memilih satu atau lebih variabel.
- Menampilkan hasil `summary()` dari variabel terpilih.

### **TAB 2 – Histogram Plot**
- Pengguna memilih variabel numerik untuk divisualisasikan.
- Slider mengatur jumlah observasi yang ingin ditampilkan.
- Histogram dibangun dengan **ggplot2** lalu dibuat interaktif menggunakan **plotly**.

---

# Dataset yang Digunakan

Dataset berikut dipakai sebagai sumber data utama aplikasi.  
**Letakkan kode ini di bagian atas `app.R` (sebelum UI dan server) atau pada file `global.R`:**

```r
MyRandData <- list( 
  Age = c(23, 45, 31, 52, 41, 29, 33, 48, 37, 26),
  Salary = c(5000, 7500, 6200, 8800, 7900, 5400, 6100, 8300, 7200, 5800),
  Performance = c(88, 92, 76, 95, 89, 84, 79, 93, 90, 81)
)

dataku_dict <- MyRandData
dataku_df <- as.data.frame(dataku_dict)

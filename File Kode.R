library(readxl)
library(dplyr)
library(ggplot2)
library(scales)

data <- read_excel("Dataset_Pendidikan_Provinsi_2025.xlsx")
View(data)

head(data)
str(data)
summary(data)


#Mengubah Nama Variabel
data1 <- data %>%
  rename(
    no = `No.`,
    provinsi = Provinsi,
    hls = HLS,
    rls = RLS,
    aps_16_18 = `APS 16-18`
  )
# Validasi Dataset
colSums(is.na(data1))
sum(duplicated(data1))
sum(duplicated(data1$provinsi))
# Pembersihan Data
data_bersih <- data1 %>%
  filter(
    !is.na(provinsi),
    !is.na(hls),
    !is.na(rls),
    !is.na(aps_16_18),
    aps_16_18 >= 0,
    aps_16_18 <= 100
  ) %>%
  distinct(provinsi, .keep_all = TRUE)

library(geodata)
library(sf)
library(dplyr)
library(ggplot2)

#Mengambil data batas administrasi provinsi Indonesia dari GADM
dir.create("data", showWarnings = FALSE)
indo <- geodata::gadm(
  country = "IDN",
  level = 1,
  path = "data",
  version = "4.1",
  resolution = 1
)
indo_sf <- st_as_sf(indo) %>%
  mutate(provinsi_join = tolower(trimws(NAME_1)))

#Menyiapkan data pendidikan & menyeragamkan nama provinsi agar cocok dengan GADM 4.1
data_peta <- data_bersih %>%
  mutate(
    provinsi_join = tolower(trimws(provinsi)),
    provinsi_join = case_when(
      provinsi_join == "dki jakarta" ~ "jakarta raya",
      provinsi_join == "di yogyakarta" ~ "yogyakarta",
      provinsi_join == "kepulauan bangka belitung" ~ "bangka belitung",
      provinsi_join == "kep. bangka belitung" ~ "bangka belitung",
      provinsi_join == "kep. riau" ~ "kepulauan riau",
      TRUE ~ provinsi_join
    )
  )

#Membuat objek peta_edu_sf dengan menggabungkan peta dan data
peta_edu_sf <- left_join(
  indo_sf,
  data_peta,
  by = "provinsi_join"
)

#Membuat visualisasi peta APS 16-18
p1_peta <- ggplot() +
  geom_sf(data = peta_edu_sf, aes(fill = aps_16_18), colour = "#FFFFFF", linewidth = 0.25) +
  scale_fill_gradient(
    low = "#FFF1C1", 
    high = "#DB8802",
    na.value = "#E2E8F0",
    name = "APS 16-18 (%)"
  ) +
  labs(
    title = "Sebaran Angka Partisipasi Sekolah (APS)\nUsia 16-18 Tahun (2025)",
    subtitle = "Visualisasi Spasial Tingkat Provinsi di Indonesia (Choropleth Map)",
    caption = "Sumber: BPS (2025) & GADM 4.1 | Catatan: Provinsi pemekaran baru mengikuti batas induk GADM"
  ) +
  theme_void(base_size = 12) +
  theme(
    plot.title = element_text(size = 15, face = "bold", colour = "#26336B"),
    plot.subtitle = element_text(size = 10.5, colour = "gray40"),
    legend.position = "bottom",
    legend.title = element_text(face = "bold"),
    plot.caption = element_text(colour = "gray50", hjust = 1, size = 8.5)
  )
print(p1_peta)

# Menghapus spasi berlebih pada nama kolom
names(data) <- trimws(names(data))
# Memeriksa nama kolom
print(names(data))
# Mengganti nama kolom agar lebih mudah digunakan
data <- data %>%
  rename(
    APS_16_18 = `APS 16-18`
  )
# Memeriksa struktur data
str(data)
# Statistik deskriptif
statistik_deskriptif <- data %>%
  summarise(
    across(
      c(HLS, RLS, APS_16_18),
      list(
        Rata_rata = ~mean(.x, na.rm = TRUE),
        Median = ~median(.x, na.rm = TRUE),
        Minimum = ~min(.x, na.rm = TRUE),
        Maksimum = ~max(.x, na.rm = TRUE),
        Standar_deviasi = ~sd(.x, na.rm = TRUE)
      )
    )
  )
print(statistik_deskriptif)
# Menghitung koefisien variasi (CV)
koefisien_variasi <- data %>%
  summarise(
    across(
      c(HLS, RLS, APS_16_18),
      ~sd(.x) / mean(.x) * 100
    )
  )

print(koefisien_variasi)

library(ggrepel)
# Grafik Scatter Plot
grafik2 <- ggplot(
  data_bersih,
  aes(x = hls, y = rls)
) +
  geom_point(
    color = "#D66B27",
    size = 3,
    alpha = 0.85
  ) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "#2878B5"
  ) +
  labs(
    title = "Hubungan HLS dan RLS",
    subtitle = "Menurut Provinsi di Indonesia Tahun 2025",
    x = "Harapan Lama Sekolah (tahun)",
    y = "Rata-rata Lama Sekolah (tahun)",
    caption = "Sumber: Dataset Pendidikan Provinsi 2025"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 14
    )
  )

print(grafik2)

# Grafik Bar Chart
# 1. Mengambil 5 provinsi tertinggi dan 5 provinsi terendah berdasarkan RLS
data_rls_ekstrem <- bind_rows(
  data_bersih %>% 
    slice_max(order_by = rls, n = 5) %>% 
    mutate(kategori = "5 Tertinggi"),
  data_bersih %>% 
    slice_min(order_by = rls, n = 5) %>% 
    mutate(kategori = "5 Terendah")
)

# 2. Membuat Grafik Bar Chart
grafik3 <- ggplot(
  data_rls_ekstrem,
  aes(x = rls, y = reorder(provinsi, rls), fill = kategori)
) +
  geom_col(width = 0.7) +
  # Menambahkan angka di ujung batang
  geom_text(
    aes(label = sprintf("%.2f", rls)), # Menampilkan 2 angka di belakang koma
    hjust = -0.15,                     # Menggeser teks sedikit ke kanan ujung batang
    size = 3.5,
    fontface = "bold",
    color = "#26336B"
  ) +
  # Mengatur warna batang (hijau kebiruan untuk tertinggi, oranye kemerahan untuk terendah)
  scale_fill_manual(
    values = c("5 Tertinggi" = "#2A9D8F", "5 Terendah" = "#E76F51"),
    name = "Kategori"
  ) +
  # Memperlebar batas sumbu X agar angka di ujung batang terkanan tidak terpotong
  scale_x_continuous(expand = expansion(mult = c(0, 0.15))) +
  labs(
    title = "5 Provinsi dengan Rata-rata Lama Sekolah (RLS)\nTertinggi dan Terendah",
    subtitle = "Indonesia Tahun 2025",
    x = "Rata-rata Lama Sekolah (tahun)",
    y = "Provinsi",
    caption = "Sumber: Dataset Pendidikan Provinsi 2025"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 14, color = "#26336B"),
    plot.subtitle = element_text(size = 11, color = "gray40"),
    axis.text.y = element_text(size = 9.5, face = "bold", color = "gray20"),
    legend.position = "top",
    panel.grid.major.y = element_blank()
  )

print(grafik3)

# Menguji hubungan HLS dan RLS
uji_korelasi <- cor.test(
  data_bersih$hls,
  data_bersih$rls,
  method = "spearman",
  exact = FALSE
)
# Mengambil nilai koefisien korelasi dan p-value
koefisien <- as.numeric(uji_korelasi$estimate)
p_value <- uji_korelasi$p.value

# Membuat keterangan angka korelasi pada scatter plot
label_korelasi <- paste0(
  "Spearman (ρ) = ", round(koefisien, 3),
  "\nP-value = ", format.pval(p_value, digits = 3, eps = 0.001)
)

# Grafik Scatter Plot
grafik2 <- ggplot(
  data_bersih,
  aes(x = hls, y = rls)
) +
  geom_point(
    color = "#D66B27",
    size = 3,
    alpha = 0.85
  ) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "#2878B5"
  ) +
  annotate(
    "text",
    x = -Inf,
    y = Inf,
    label = label_korelasi,
    hjust = -0.05,
    vjust = 1.3,
    size = 3.5,
    fontface = "bold",
    color = "#26336B"
  ) +
  labs(
    title = "Hubungan HLS dan RLS",
    subtitle = "Menurut Provinsi di Indonesia Tahun 2025",
    x = "Harapan Lama Sekolah (tahun)",
    y = "Rata-rata Lama Sekolah (tahun)",
    caption = "Sumber: Dataset Pendidikan Provinsi 2025"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 14
    )
  )

print(grafik2)
# Menampilkan hasil pengujian
print(uji_korelasi)

# Mengambil nilai koefisien korelasi
koefisien <- uji_korelasi$estimate

# Mengambil nilai signifikansi
p_value <- uji_korelasi$p.value

cat("Koefisien Korelasi Spearman:", koefisien, "\n")
cat("P-value:", p_value, "\n")

# Kesimpulan pengujian
if (p_value < 0.05) {
  cat("Kesimpulan: H0 ditolak. Terdapat hubungan yang signifikan antara HLS dan RLS.\n")
} else {
  cat("Kesimpulan: H0 tidak ditolak. Belum terdapat bukti hubungan yang signifikan antara HLS dan RLS.\n")
}


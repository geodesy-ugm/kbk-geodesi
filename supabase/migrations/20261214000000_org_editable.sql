-- =====================================================================
-- Struktur organisasi & teks situs dapat diedit penuh dari admin
--  * labs.description : deskripsi tiap laboratorium/bidang keahlian (4 bahasa)
--  * baris site_texts baru agar muncul di menu "Teks situs"
--    (isi kosong = website memakai teks bawaan)
-- Aman dijalankan ulang.
-- =====================================================================

alter table public.labs
  add column if not exists description jsonb not null default '{}'
  check (public.is_i18n(description, 2000));

-- Isi awal deskripsi lab dari teks bawaan website (hanya jika masih kosong)
update public.labs set description = '{"id":"Penentuan posisi teliti dengan GNSS dan CORS, pemantauan deformasi kerak bumi dan sesar aktif (termasuk InSAR), serta pemodelan geoid dan medan gaya berat.","en":"Precise positioning with GNSS and CORS, monitoring of crustal deformation and active faults (including InSAR), and geoid and gravity field modelling.","zh":"利用 GNSS 和 CORS 进行精密定位，监测地壳形变与活动断层（包括 InSAR），以及大地水准面与重力场建模。","ja":"GNSS・CORSによる精密測位、地殻変動と活断層のモニタリング（InSARを含む）、ジオイド・重力場のモデリング。"}'::jsonb where slug = 'geodesi-geometri-fisis' and description = '{}'::jsonb;
update public.labs set description = '{"id":"Survei batimetri dengan echosounder single- dan multibeam, pemetaan wilayah pesisir dan perairan, serta aspek geospasial hukum laut dan batas maritim.","en":"Bathymetric surveys with single- and multibeam echosounders, coastal and marine mapping, and the geospatial aspects of the law of the sea and maritime boundaries.","zh":"使用单波束和多波束测深仪进行水深测量，海岸与水域测图，以及海洋法与海洋边界的地理空间问题。","ja":"シングルビーム・マルチビーム測深機による水深測量、沿岸・海域のマッピング、海洋法と海洋境界の地理空間的側面。"}'::jsonb where slug = 'hidrografi' and description = '{}'::jsonb;
update public.labs set description = '{"id":"Survei rekayasa presisi tinggi untuk konstruksi dan infrastruktur, pemantauan deformasi jembatan dan bangunan, jaring kontrol, serta pemindaian 3D dengan laser scanner.","en":"High-precision engineering surveys for construction and infrastructure, deformation monitoring of bridges and buildings, control networks, and 3D laser scanning.","zh":"面向施工与基础设施的高精度工程测量、桥梁和建筑物形变监测、控制网以及三维激光扫描。","ja":"建設・インフラ向けの高精度な工学測量、橋梁・建物の変形モニタリング、基準点網、3次元レーザースキャン。"}'::jsonb where slug = 'survei-keteknikan' and description = '{}'::jsonb;

-- Teks situs yang bisa diubah admin
insert into public.site_texts (key, label, value) values
  ('hero.title', 'Beranda – judul besar hero (kosongkan = "Memetakan bumi, dari Jogja ke dunia.")', '{}'::jsonb),
  ('hero.subtitle', 'Beranda – paragraf di bawah judul hero (kosongkan = teks bawaan)', '{}'::jsonb),
  ('org.eyebrow', 'Profil – label kecil di atas judul struktur organisasi', '{"id":"Organisasi","en":"Organization","zh":"组织","ja":"組織"}'::jsonb),
  ('org.title', 'Profil – judul bagian struktur organisasi', '{"id":"Struktur Organisasi KBK Geodesi","en":"KBK Geodesi Organizational Structure","zh":"KBK Geodesi 组织结构","ja":"KBK Geodesi 組織図"}'::jsonb),
  ('org.desc', 'Profil – paragraf pengantar struktur organisasi (opsional)', '{}'::jsonb),
  ('org.unit', 'Profil – judul kotak ringkasan (mis. KBK Geodesi)', '{"id":"KBK Geodesi","en":"KBK Geodesi","zh":"KBK Geodesi","ja":"KBK Geodesi"}'::jsonb),
  ('training.title', 'Beranda – judul kartu Pelatihan (kosongkan = teks bawaan)', '{}'::jsonb),
  ('training.desc', 'Beranda – deskripsi kartu Pelatihan (kosongkan = teks bawaan)', '{}'::jsonb)
on conflict (key) do nothing;

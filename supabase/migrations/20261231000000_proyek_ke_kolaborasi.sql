-- =====================================================================
-- Istilah "Proyek" → "Kolaborasi" pada teks situs yang tersimpan di database
--  * Hanya tabel site_texts. Isi kegiatan dan portofolio tidak disentuh
--    karena dapat memuat nama resmi.
--  * Kode internal (category = 'project', kolom projects, kunci banner.project.*)
--    sengaja tetap.
-- Aman dijalankan ulang.
-- =====================================================================

-- Bahasa Indonesia: semua teks situs
update public.site_texts
set value = jsonb_set(value, '{id}', to_jsonb(
  replace(replace(replace(value->>'id',
    'PROYEK', 'KOLABORASI'), 'Proyek', 'Kolaborasi'), 'proyek', 'kolaborasi')))
where value->>'id' ~* 'proyek';

-- Inggris, Mandarin, Jepang: hanya frasa bawaan pada tiga teks banner
update public.site_texts
set value = replace(replace(replace(replace(replace(replace(replace(replace(replace(value::text,
    'Research Projects', 'Research Collaborations'),
    'Geospatial research projects in', 'Geospatial research collaborations in'),
    'expertise themes, projects, outputs', 'expertise themes, collaboration, outputs'),
    '地理空间研究项目：', '地理空间合作研究：'),
    '研究项目', '合作研究'),
    '专业主题、项目、成果', '专业主题、合作、成果'),
    '地理空間研究プロジェクト。', '地理空間分野の共同研究。'),
    '研究プロジェクト', '共同研究'),
    '専門テーマ、プロジェクト、成果', '専門テーマ、共同研究、成果')::jsonb
where key in ('banner.project.title', 'banner.project.desc', 'banner.portofolio.desc');

-- Perbaikan data kalimat contoh (jalankan sekali di SQL Editor)

-- 1) Tanda "pronoun" yang salah dipasang di nama orang -> dihapus / diganti
update words set tanda = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tanda) e where e->>'g' <> 'pronoun')
 where id in (28, 41);                       -- "Rara and Loli speak...", "Naldo exercises..."
update words set tanda = jsonb_build_array(
    jsonb_build_object('t','helps','g','verb-s-es','d',jsonb_build_array('help','helping','helped')))
  || (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tanda) e where e->>'g' <> 'pronoun')
 where id = 38;                              -- "Lani helps Lola's mother."

-- 2) Arti kalimat jamak (subjek/benda jamak) supaya terlihat jamak
update words set contoh_arti = 'Katak-katak melompat tinggi.'            where id = 192;
update words set contoh_arti = 'Zebra-zebra punya garis hitam putih.'    where id = 197;
update words set contoh_arti = 'Lebah-lebah membuat madu.'               where id = 198;
update words set contoh_arti = 'Sayur-sayuran baik untukmu.'             where id = 216;
update words set contoh_arti = 'Tomat-tomat berwarna merah.'             where id = 218;
update words set contoh_arti = 'Burung-burung terbang di langit.'        where id = 237;
update words set contoh_arti = 'Burung-burung hantu tidak tidur di malam hari.' where id = 273;
update words set contoh_arti = 'Apakah paus-paus sangat besar?'          where id = 277;
update words set contoh_arti = 'Penguin-penguin tidak terbang.'          where id = 283;
update words set contoh_arti = 'Apakah kamu punya saudara-saudara kandung?' where id = 286;
update words set contoh_arti = 'Kedua mata saya berwarna cokelat.'       where id = 146;
update words set contoh_arti = 'Gigi-giginya berwarna putih.'            where id = 150;
update words set contoh_arti = 'Kedua bahunya kuat.'                     where id = 153;
update words set contoh_arti = 'Kedua lengan saya panjang.'              where id = 154;
update words set contoh_arti = 'Kedua tangannya dingin.'                 where id = 155;
update words set contoh_arti = 'Kedua orang tua saya bahagia.'           where id = 164;
update words set contoh_arti = 'Apakah sepatu-sepatunya sudah tua?'      where id = 256;

-- 3) Salah ketik
update words set contoh = 'Lola eats breakfast.'                                   where id = 6;
update words set contoh = 'Dodi and Dedi pray in the morning.', contoh_arti = 'Dodi dan Dedi sholat di pagi hari.' where id = 2;
update words set contoh = 'She brushes her teeth.'                                 where id = 4;
update words set contoh = 'My father is tall.'                                     where id = 251;
update words set contoh = 'The boy is not short.'                                  where id = 252;
update words set contoh = 'Dodi takes his girlfriend to the park.', contoh_arti = 'Dodi mengantarkan ceweknya ke taman.' where id = 32;
update words set contoh = 'They always pick up their boss.', contoh_arti = 'Mereka selalu menjemput bos mereka.'     where id = 40;

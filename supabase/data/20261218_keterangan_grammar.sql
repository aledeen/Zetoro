-- Keterangan grammar dibuat lebih simpel & jelas (jalankan sekali di SQL Editor)

update grammars set
 judul = 'To be (am / is / are)',
 rumus = 'I + am · He / She / It / satu benda + is · You / We / They / benda jamak + are',
 penjelasan = 'Am, is, are artinya "adalah" atau "ada di". Dipakai kalau kalimatnya tidak punya kata kerja, misalnya untuk menjelaskan sifat, keadaan, pekerjaan, atau tempat.',
 detail = $$1. Pilih sesuai subjeknya:
• I → am (I am happy.)
• He, she, it, satu orang/hewan/benda → is (The cat is small.)
• You, we, they, dua atau lebih → are (My parents are at home.)
2. Kalimat negatif: tambah not setelah am/is/are → I am not tired. She isn't sad. They aren't here.
3. Kalimat tanya: pindahkan am/is/are ke depan → Are you tired? Is she okay?
4. Kalau ada my/your/his + benda, lihat bendanya: My cat is cute (satu kucing). My cats are cute (banyak kucing).$$,
 contoh = $$I am a student.
She is happy.
They are at home.
He is not lazy.
Are Budi and Dedi happy?
Budi's clients are rich.$$,
 kunci = 'am/is/are, subjek/subject, i/saya, he/she/it/dia, you/kamu, we/kami/kita, they/mereka, tunggal/satu, jamak/banyak, tidak ada kata kerja'
where key = 'to-be';

update grammars set
 judul = 'Pronoun subjek (I, you, he, she, it, we, they)',
 rumus = 'I · you · he · she · it · we · they',
 penjelasan = 'Kata ganti untuk pelaku kalimat (subjek). Letaknya di awal kalimat, sebelum kata kerja atau am/is/are.',
 detail = $$• I = saya / aku
• you = kamu / kalian
• he = dia (laki-laki)
• she = dia (perempuan)
• it = satu benda atau hewan
• we = kami / kita
• they = mereka, atau benda/hewan yang banyak
Pronoun menentukan bentuk kata kerja dan am/is/are sesudahnya: He reads (pakai s), They read (tanpa s).$$,
 contoh = $$He reads a book.
We play football.
It is my cat.
They are my friends.$$,
 kunci = 'subjek/subject/pelaku, kata ganti/pronoun, i/saya, you/kamu, he/laki, she/perempuan, it/benda/hewan, we/kami/kita, they/mereka'
where key = 'pronoun';

update grammars set
 judul = 'Simple Present',
 rumus = 'I / You / We / They / benda jamak + kata kerja dasar · He / She / It / satu orang + kata kerja + s/es',
 penjelasan = 'Dipakai untuk kebiasaan, rutinitas, dan fakta yang selalu benar.',
 detail = $$1. Kata yang sering muncul: every day, always, usually, often, sometimes.
2. He, she, it, atau satu orang/hewan/benda → kata kerja + s/es (She goes. Lola eats.)
3. I, you, we, they, atau dua lebih → kata kerja dasar tanpa s (I go. They eat.)
4. Negatif: do not (don't) / does not (doesn't) + kata kerja dasar → I don't like tea. She doesn't like tea.
5. Tanya: Do / Does + subjek + kata kerja dasar? → Do you like coffee? Does he work here?
Ingat: setelah does / doesn't, kata kerjanya tidak pakai s lagi.$$,
 contoh = $$I wake up at 5 a.m.
She goes to school every day.
Water boils at 100 degrees.
Do you like coffee?
The cat does not like fish.$$,
 kunci = 'kebiasaan/rutinitas/setiap hari, fakta, kata kerja dasar/verb 1/v1, tanpa s, i/saya, you/kamu, we/kami/kita, they/mereka, jamak/banyak, do/does'
where key = 'simple-present';

update grammars set
 judul = 'Kata kerja + s / es',
 rumus = 'He / She / It / satu orang + kata kerja + s/es (eat → eats, go → goes, study → studies)',
 penjelasan = 'Di Simple Present, kalau subjeknya he, she, it, atau satu orang/hewan/benda, kata kerjanya ditambah -s atau -es.',
 detail = $$1. Biasanya cukup + s: eat → eats, play → plays.
2. + es kalau berakhiran o, s, ss, sh, ch, x: go → goes, wash → washes, watch → watches.
3. Huruf mati + y → y diganti ies: study → studies, cry → cries. (play → plays, karena sebelum y ada huruf hidup.)
4. have → has: She has a cat.
5. Kalimat negatif dan tanya tidak pakai s: She doesn't eat. Does he work?$$,
 contoh = $$He eats rice.
My mother cooks every morning.
She studies English.
Akbar has a book.$$,
 kunci = 'he/she/it/dia, satu/tunggal/seorang, orang ketiga, tambah s/es/+s, subjek/subject'
where key = 'verb-s-es';

update grammars set
 judul = 'Kata benda jamak (plural)',
 rumus = 'benda + s / es (book → books, box → boxes)',
 penjelasan = $$Kalau bendanya lebih dari satu, kata bendanya ditambah -s atau -es. Jangan pakai tanda petik ('): book's artinya milik buku, bukan banyak buku.$$,
 detail = $$1. Biasanya + s: cat → cats, car → cars.
2. + es kalau berakhiran s, ss, sh, ch, x, z: class → classes, watch → watches, box → boxes.
3. Huruf mati + y → ies: baby → babies, city → cities.
4. Tidak beraturan (dihafal): child → children, man → men, woman → women, foot → feet, tooth → teeth, mouse → mice.
5. Ada yang tetap sama: fish → fish, sheep → sheep.
Benda jamak memakai are dan kata kerja tanpa s: The cats are cute. Birds fly.$$,
 contoh = $$I have two books.
The children are playing.
She brushes her teeth.
Birds fly in the sky.$$,
 kunci = 'jamak/banyak/plural/lebih dari satu, tambah s/es, dua/beberapa'
where key = 'plural';

update grammars set
 judul = 'Article a / an / the',
 rumus = 'a + bunyi huruf mati (a book) · an + bunyi huruf hidup a, i, u, e, o (an apple) · the + benda yang sudah jelas (the door)',
 penjelasan = 'a dan an artinya "sebuah / seekor / seorang" untuk satu benda yang belum jelas yang mana. the artinya "itu", untuk benda yang sudah jelas yang mana.',
 detail = $$1. Lihat bunyinya, bukan hurufnya: a university (dibaca "yu"), an hour (h tidak dibaca).
2. a / an hanya untuk satu benda. Benda jamak tidak pakai a/an: a cat → cats.
3. the dipakai kalau bendanya sudah disebut sebelumnya, sudah tahu yang mana, atau cuma ada satu: the sun, the door.$$,
 contoh = $$I eat an apple.
She has a cat.
Close the door, please.$$,
 kunci = 'huruf hidup/vokal, huruf mati/konsonan, bunyi, satu/sebuah/seekor/seorang, sudah jelas/itu/tertentu, belum jelas'
where key = 'article';

update grammars set
 judul = 'Possessive (my, your, his…)',
 rumus = $$my · your · his · her · its · our · their · nama + 's → diletakkan sebelum kata benda$$,
 penjelasan = 'Menunjukkan milik siapa sebuah benda. Letaknya sebelum kata benda: my bag = tas saya.',
 detail = $$• my = milik saya
• your = milik kamu / kalian
• his = milik dia (laki-laki)
• her = milik dia (perempuan)
• its = milik benda / hewan
• our = milik kami / kita
• their = milik mereka
• nama + 's = milik orang itu: Ali's book = buku Ali
Hati-hati: I, he, she itu pelaku. My, his, her itu pemilik. (He is tall. His bag is big.)$$,
 contoh = $$This is my bag.
Her house is big.
They wash their car.
Ali's book is new.$$,
 kunci = $$milik/punya/kepemilikan, my/saya, your/kamu, his/laki, her/perempuan, its/benda/hewan, our/kami/kita, their/mereka, 's$$
where key = 'possessive';

update grammars set
 judul = 'Preposition tempat (in, on, at)',
 rumus = 'in = di dalam · on = di atas / menempel · at = di (titik atau tempat tertentu)',
 penjelasan = 'Kata depan untuk menunjukkan posisi atau tempat.',
 detail = $$• in → di dalam ruang atau wilayah: in the room, in the box, in Jakarta.
• on → di atas atau menempel di permukaan, juga nama jalan: on the table, on the wall, on Sudirman Street.
• at → di satu titik atau tempat kegiatan, juga alamat lengkap: at home, at school, at the door, at 11A Sudirman Street.
Cara gampang: kota / negara → in, jalan → on, alamat lengkap / tempat kegiatan → at.$$,
 contoh = $$The book is on the table.
I am at home.
She lives in Bandung.
I live on Sudirman Street.
I live at 11A Sudirman Street.$$,
 kunci = 'in/di dalam, on/di atas/permukaan/menempel, at/titik/alamat, tempat/posisi, kota/jalan'
where key = 'prep-place';

-- level Menengah & Lanjut: sedikit dirapikan
update grammars set detail = $$1. Pilih am / is / are sesuai subjek: I am, he/she/it is, you/we/they are.
2. Kata kerjanya + ing: read → reading, play → playing.
3. Berakhiran e → e dihapus: make → making, write → writing.
4. Kata pendek huruf mati-hidup-mati → huruf terakhir digandakan: run → running, swim → swimming.
Sering muncul bersama: now, right now, at the moment.$$
where key = 'present-continuous';

update grammars set detail = $$Setelah can / must / should, kata kerja selalu bentuk dasar tanpa s: She can swim (bukan She can swims).
Negatif: cannot / can't, must not, should not.$$
where key = 'modal';

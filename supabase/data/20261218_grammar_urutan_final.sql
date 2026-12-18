-- Urutan dibuat: I, you, they, we, she, he, it (dan my, your, their, our, her, his, its). Bahasa dibuat lebih gampang untuk pemula.

update grammars set
 judul = 'To be (is / am / are)',
 rumus = 'I + am · You / They / We / banyak benda + are · She / He / It / satu benda + is',
 penjelasan = 'Is, am, are artinya "adalah" atau "ada di". Dipakai kalau kalimatnya tidak punya kata kerja (kata kerja = kata kegiatan seperti makan, tidur, pergi).',
 detail = $$1. Pilih sesuai subjeknya (subjek = siapa yang dibicarakan):
• I → am (I am happy.)
• You, they, we, dua atau lebih → are (My parents are at home.)
• She, he, it, satu orang/hewan/benda → is (The cat is small.)
2. Kalimat tidak (negatif): tambah not setelah is/am/are → I am not tired. They aren't here. She isn't sad.
3. Kalimat tanya: is/am/are pindah ke depan → Are you tired? Is she okay?
4. Kalau ada my/your/his + benda, lihat bendanya: My cat is cute (satu kucing). My cats are cute (banyak kucing).$$,
 kunci = 'is/am/are, subjek/subject, i/saya, you/kamu, they/mereka, we/kami/kita, she/he/it/dia, banyak/jamak, satu/tunggal, tidak ada kata kerja'
where key = 'to-be';

update grammars set
 judul = 'Pronoun subjek (I, you, they, we, she, he, it)',
 rumus = 'I · you · they · we · she · he · it',
 penjelasan = 'Kata pengganti orang, hewan, atau benda yang melakukan sesuatu (subjek). Letaknya di depan, sebelum kata kerja atau is/am/are.',
 detail = $$• I = saya / aku
• you = kamu / kalian
• they = mereka, atau banyak benda/hewan
• we = kami / kita
• she = dia (perempuan)
• he = dia (laki-laki)
• it = satu benda atau hewan
Subjek menentukan kata kerja sesudahnya: They read (tanpa s), She reads (pakai s).$$,
 contoh = $$I like tea.
You are smart.
They are my friends.
We are happy.
She reads a book.
He plays football.
It is my cat.$$,
 kunci = 'subjek/subject/pelaku, kata ganti/pronoun, i/saya, you/kamu, they/mereka, we/kami/kita, she/perempuan, he/laki, it/benda/hewan'
where key = 'pronoun';

update grammars set
 rumus = 'I / You / They / We / banyak benda + kata kerja biasa · She / He / It / satu orang + kata kerja + s/es',
 penjelasan = 'Dipakai untuk kebiasaan (hal yang sering dilakukan) dan fakta (hal yang selalu benar).',
 detail = $$1. Kata yang sering muncul: every day (setiap hari), always (selalu), usually (biasanya), often (sering), sometimes (kadang-kadang).
2. I, you, they, we, atau dua lebih → kata kerja biasa tanpa s (I go. They eat.)
3. She, he, it, atau satu orang/hewan/benda → kata kerja + s/es (She goes. Lola eats.)
4. Kalimat tidak: don't (do not) / doesn't (does not) + kata kerja biasa → I don't like tea. She doesn't like tea.
5. Kalimat tanya: Do / Does di depan → Do you like coffee? Does he work here?
Ingat: kalau sudah ada does / doesn't, kata kerjanya tidak pakai s lagi.$$,
 kunci = 'kebiasaan/rutinitas/setiap hari, fakta, kata kerja dasar/kata kerja biasa/verb 1/v1, tanpa s, i/saya, you/kamu, they/mereka, we/kami/kita, banyak/jamak, do/does'
where key = 'simple-present';

update grammars set
 rumus = 'She / He / It / satu orang + kata kerja + s/es (eat → eats, go → goes, study → studies)',
 penjelasan = 'Kalau subjeknya she, he, it, atau satu orang/hewan/benda, kata kerjanya ditambah -s atau -es.',
 detail = $$1. Biasanya cukup + s: eat → eats, play → plays.
2. + es kalau akhirnya o, s, ss, sh, ch, x: go → goes, wash → washes, watch → watches.
3. Akhirnya y dan sebelumnya huruf mati (bukan a, i, u, e, o) → y jadi ies: study → studies, cry → cries. Tapi play → plays (sebelum y ada huruf a).
4. have → has: She has a cat.
5. Kalimat tidak dan tanya tidak pakai s: She doesn't eat. Does he work?$$,
 kunci = 'she/he/it/dia, satu/tunggal/seorang, orang ketiga, tambah s/es/+s, subjek/subject'
where key = 'verb-s-es';

update grammars set
 penjelasan = $$Kalau bendanya lebih dari satu, tambah -s atau -es di belakangnya. Jangan pakai tanda petik ('): book's artinya "milik buku", bukan "banyak buku".$$,
 detail = $$1. Biasanya + s: cat → cats, car → cars.
2. + es kalau akhirnya s, ss, sh, ch, x, z: class → classes, watch → watches, box → boxes.
3. Akhirnya y dan sebelumnya huruf mati → ies: baby → babies, city → cities.
4. Ada yang berubah (dihafal): child → children, man → men, woman → women, foot → feet, tooth → teeth, mouse → mice.
5. Ada yang tetap sama: fish → fish, sheep → sheep.
Kalau bendanya banyak, pakai are dan kata kerja tanpa s: The cats are cute. Birds fly.$$
where key = 'plural';

update grammars set
 rumus = 'a + bunyi huruf mati (a book) · an + bunyi huruf a, i, u, e, o (an apple) · the + benda yang sudah jelas (the door)',
 penjelasan = 'a dan an artinya "sebuah / seekor / seorang" untuk satu benda yang belum jelas yang mana. the artinya "itu", untuk benda yang sudah jelas yang mana.',
 detail = $$1. Dengarkan bunyinya, bukan tulisannya: a university (dibaca "yu"), an hour (h tidak dibaca).
2. a / an hanya untuk satu benda. Kalau banyak, tidak pakai a/an: a cat → cats.
3. the dipakai kalau bendanya sudah disebut sebelumnya, sudah tahu yang mana, atau cuma ada satu di dunia: the sun, the door.$$
where key = 'article';

update grammars set
 rumus = $$my · your · their · our · her · his · its · nama + 's → ditaruh sebelum benda$$,
 penjelasan = 'Menunjukkan benda itu milik siapa. Ditaruh sebelum bendanya: my bag = tas saya.',
 detail = $$• my = milik saya
• your = milik kamu / kalian
• their = milik mereka
• our = milik kami / kita
• her = milik dia (perempuan)
• his = milik dia (laki-laki)
• its = milik benda / hewan
• nama + 's = milik orang itu: Ali's book = buku Ali
Hati-hati: I, she, he itu yang melakukan. My, her, his itu yang punya. (He is tall. His bag is big.)$$,
 kunci = $$milik/punya/kepemilikan, my/saya, your/kamu, their/mereka, our/kami/kita, her/perempuan, his/laki, its/benda/hewan, 's$$
where key = 'possessive';

update grammars set
 rumus = 'in = di dalam · on = di atas / menempel · at = di (satu tempat tertentu)',
 penjelasan = 'Kata depan untuk menunjukkan letak atau tempat.',
 detail = $$• in → di dalam ruangan, kota, atau negara: in the room, in the box, in Jakarta.
• on → di atas atau menempel, juga nama jalan: on the table, on the wall, on Sudirman Street.
• at → di satu tempat tertentu atau alamat lengkap: at home, at school, at the door, at 11A Sudirman Street.
Cara gampang: kota / negara → in, jalan → on, alamat lengkap / rumah / sekolah → at.$$,
 kunci = 'in/di dalam, on/di atas/menempel, at/tempat tertentu/alamat, tempat/letak/posisi, kota/jalan'
where key = 'prep-place';

update grammars set
 rumus = 'is / am / are + kata kerja + ing',
 penjelasan = 'Untuk kegiatan yang sedang terjadi sekarang (sedang …).',
 detail = $$1. Pilih is / am / are sesuai subjek: I am · you / they / we are · she / he / it is.
2. Kata kerjanya + ing: read → reading, play → playing.
3. Akhirnya e → e dibuang: make → making, write → writing.
4. Kata pendek seperti run, swim → huruf terakhir ditulis dua kali: run → running, swim → swimming.
Sering muncul bersama: now (sekarang), right now (saat ini), at the moment (saat ini).$$,
 kunci = 'sedang/sekarang/saat ini, is/am/are, ing'
where key = 'present-continuous';

update grammars set
 rumus = 'Subjek + kata kerja bentuk ke-2 (V2): biasanya + ed, ada yang berubah',
 penjelasan = 'Untuk kejadian yang sudah selesai di waktu lalu (kemarin, minggu lalu, dulu).',
 detail = $$1. Biasanya + ed: play → played, watch → watched.
2. Ada yang berubah dan harus dihafal: go → went, eat → ate, see → saw, have → had.
3. Kalimat tidak: did not (didn't) + kata kerja biasa → I didn't go.
4. Kalimat tanya: Did di depan + kata kerja biasa → Did you eat?
Kata yang sering muncul: yesterday (kemarin), last night (tadi malam), ago (yang lalu).$$,
 kunci = 'lampau/masa lalu/kemarin/sudah terjadi, v2/ed, did'
where key = 'simple-past';

update grammars set
 rumus = 'will + kata kerja biasa · is / am / are + going to + kata kerja biasa',
 penjelasan = 'Untuk hal yang akan terjadi nanti.',
 detail = $$1. will + kata kerja biasa → untuk keputusan saat itu, janji, atau tebakan: I will help you.
2. is / am / are + going to + kata kerja biasa → untuk rencana yang sudah dibuat: I am going to visit my aunt tomorrow.
Kata yang sering muncul: tomorrow (besok), later (nanti), next week (minggu depan).$$,
 kunci = 'akan/nanti/besok, will, going to, rencana'
where key = 'future';

update grammars set
 rumus = 'can / must / should + kata kerja biasa',
 penjelasan = 'Kata bantu: can = bisa, must = harus, should = sebaiknya.',
 detail = $$Setelah can / must / should, kata kerjanya selalu biasa, tanpa s: She can swim (bukan She can swims).
Kalimat tidak: cannot / can't (tidak bisa), must not (tidak boleh), should not (sebaiknya tidak).$$,
 kunci = 'bisa/mampu, harus, sebaiknya/saran, tanpa s/kata kerja dasar'
where key = 'modal';

update grammars set
 rumus = 'at + jam · on + hari / tanggal · in + bulan / tahun / pagi-siang-sore',
 detail = $$• at → jam dan waktu tertentu: at 7 o'clock, at night (malam), at noon (siang).
• on → hari dan tanggal: on Monday, on 17 August, on my birthday.
• in → bulan, tahun, dan bagian hari: in July, in 2026, in the morning, in the evening.$$,
 kunci = 'jam/at, hari/tanggal/on, bulan/tahun/pagi/in, waktu'
where key = 'prep-time';

update grammars set
 rumus = 'kata sifat + er + than (lebih …) · the + kata sifat + est (paling …) · more / most + kata sifat panjang',
 penjelasan = 'Untuk membandingkan: lebih … dari, atau paling ….',
 detail = $$1. Kata pendek: tall → taller (lebih tinggi) → the tallest (paling tinggi).
2. Kata panjang: beautiful → more beautiful → the most beautiful.
3. Ada yang berubah (dihafal): good → better → the best, bad → worse → the worst.$$,
 kunci = 'lebih/membandingkan, paling, er/est, than, more/most'
where key = 'comparison';

update grammars set
 rumus = 'there is + satu benda · there are + banyak benda',
 penjelasan = 'Artinya "ada", untuk mengatakan sesuatu ada di suatu tempat.',
 detail = $$1. there is + a/an + satu benda: There is a cat in the kitchen.
2. there are + banyak benda: There are three chairs.
3. Kalimat tanya: Is there …? / Are there …?
4. Kalimat tidak: there isn't / there aren't.$$,
 kunci = 'ada, satu/tunggal/is, banyak/jamak/are'
where key = 'there-is';

update grammars set
 rumus = 'have / has + kata kerja bentuk ke-3 (V3)',
 penjelasan = 'Untuk pengalaman, atau sesuatu yang sudah terjadi dan hasilnya masih ada sekarang.',
 detail = $$1. I / you / they / we + have · she / he / it + has.
2. Kata kerja bentuk ke-3: finish → finished, eat → eaten, go → gone, see → seen.
Kata yang sering muncul: already (sudah), yet (belum), just (baru saja), ever (pernah), never (tidak pernah), since (sejak), for (selama).$$,
 kunci = 'sudah/pernah/pengalaman, have/has, v3, masih'
where key = 'present-perfect';

update grammars set
 penjelasan = 'Untuk kegiatan yang sedang terjadi di waktu tertentu di masa lalu (tadi sedang …).',
 detail = $$1. I was · you / they / we were · she / he / it was, lalu kata kerja + ing.
2. Sering dengan when (ketika) atau while (sementara): kegiatan panjang (sedang …) terpotong kejadian pendek.
Contoh: I was sleeping when you called. (Saya sedang tidur ketika kamu menelepon.)$$,
 kunci = 'sedang/tadi/masa lalu, was/were, ing, when/while'
where key = 'past-continuous';

update grammars set
 rumus = 'is / am / are / was / were + kata kerja bentuk ke-3 (+ by …)',
 penjelasan = 'Kalimat yang fokus ke benda yang dikenai pekerjaan (di-…), bukan ke pelakunya.',
 detail = $$Aktif: My mother cooks the rice. (Ibu memasak nasi.)
Pasif: The rice is cooked by my mother. (Nasi dimasak oleh ibu.)
is / am / are = sekarang · was / were = dulu · will be = nanti.$$,
 kunci = 'di-/dikenai, by/oleh, v3, to be'
where key = 'passive';

update grammars set
 penjelasan = 'Kalimat pengandaian: kalau … maka ….',
 detail = $$1. Bisa terjadi: If + kalimat sekarang, will + kata kerja → If it rains, I will stay home.
2. Hanya khayalan: If + kalimat lampau, would + kata kerja → If I had wings, I would fly.$$,
 kunci = 'kalau/jika/andai, if, will, would'
where key = 'conditional';

update grammars set
 penjelasan = 'Setelah kata kerja tertentu, kata kerja berikutnya memakai -ing atau to + kata kerja biasa.',
 detail = $$1. Diikuti -ing: enjoy (menikmati), finish (selesai), mind (keberatan), avoid (menghindari) → I enjoy reading.
2. Diikuti to: want (mau), need (perlu), plan (berencana), decide (memutuskan), hope (berharap) → I want to learn.
3. Setelah kata depan (at, in, of, for…) selalu -ing: good at swimming.$$,
 kunci = 'ing, to, setelah kata kerja, enjoy/want'
where key = 'gerund-infinitive';

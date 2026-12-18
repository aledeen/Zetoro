-- Contoh GFS diberi arti: format per baris "English | Arti"
update grammars set contoh = $$I am a student. | Saya seorang murid.
She is happy. | Dia (perempuan) senang.
They are at home. | Mereka ada di rumah.
He is not lazy. | Dia (laki-laki) tidak malas.
Are Budi and Dedi happy? | Apakah Budi dan Dedi senang?
Budi's clients are rich. | Klien-klien Budi kaya.$$ where key = 'to-be';
update grammars set contoh = $$I like tea. | Saya suka teh.
You are smart. | Kamu pintar.
They are my friends. | Mereka teman-teman saya.
We are happy. | Kami senang.
She reads a book. | Dia (perempuan) membaca buku.
He plays football. | Dia (laki-laki) bermain sepak bola.
It is my cat. | Itu kucing saya.$$ where key = 'pronoun';
update grammars set contoh = $$I wake up at 5 a.m. | Saya bangun jam 5 pagi.
She goes to school every day. | Dia pergi ke sekolah setiap hari.
Water boils at 100 degrees. | Air mendidih pada 100 derajat.
Do you like coffee? | Apakah kamu suka kopi?
The cat does not like fish. | Kucing itu tidak suka ikan.$$ where key = 'simple-present';
update grammars set contoh = $$He eats rice. | Dia makan nasi.
My mother cooks every morning. | Ibu saya memasak setiap pagi.
She studies English. | Dia belajar bahasa Inggris.
Akbar has a book. | Akbar punya sebuah buku.$$ where key = 'verb-s-es';
update grammars set contoh = $$I have two books. | Saya punya dua buku.
The children are playing. | Anak-anak itu sedang bermain.
She brushes her teeth. | Dia menggosok gigi-giginya.
Birds fly in the sky. | Burung-burung terbang di langit.$$ where key = 'plural';
update grammars set contoh = $$I eat an apple. | Saya makan sebuah apel.
She has a cat. | Dia punya seekor kucing.
Close the door, please. | Tolong tutup pintunya.$$ where key = 'article';
update grammars set contoh = $$This is my bag. | Ini tas saya.
Her house is big. | Rumahnya (perempuan) besar.
They wash their car. | Mereka mencuci mobil mereka.
Ali's book is new. | Buku Ali baru.$$ where key = 'possessive';
update grammars set contoh = $$The book is on the table. | Buku itu ada di atas meja.
I am at home. | Saya ada di rumah.
She lives in Bandung. | Dia tinggal di Bandung.
I live on Sudirman Street. | Saya tinggal di Jalan Sudirman.
I live at 11A Sudirman Street. | Saya tinggal di Jalan Sudirman nomor 11A.$$ where key = 'prep-place';
update grammars set contoh = $$I am reading a book. | Saya sedang membaca buku.
She is cooking now. | Dia sedang memasak sekarang.
They are playing outside. | Mereka sedang bermain di luar.$$ where key = 'present-continuous';
update grammars set contoh = $$I went to the market yesterday. | Saya pergi ke pasar kemarin.
She cooked rice last night. | Dia memasak nasi tadi malam.
We watched a movie. | Kami menonton film.$$ where key = 'simple-past';
update grammars set contoh = $$I will call you later. | Saya akan meneleponmu nanti.
She is going to study tonight. | Dia akan belajar nanti malam.
It will rain soon. | Sebentar lagi akan hujan.$$ where key = 'future';
update grammars set contoh = $$I can swim. | Saya bisa berenang.
You must wear a helmet. | Kamu harus memakai helm.
You should drink water. | Kamu sebaiknya minum air.$$ where key = 'modal';
update grammars set contoh = $$I wake up at 5 a.m. | Saya bangun jam 5 pagi.
We go to the mosque on Friday. | Kami pergi ke masjid pada hari Jumat.
She was born in 2010. | Dia lahir pada tahun 2010.$$ where key = 'prep-time';
update grammars set contoh = $$My bag is bigger than yours. | Tas saya lebih besar dari tasmu.
She is the tallest in the class. | Dia yang paling tinggi di kelas.
This book is more interesting. | Buku ini lebih menarik.$$ where key = 'comparison';
update grammars set contoh = $$There is a cat in the kitchen. | Ada seekor kucing di dapur.
There are three chairs. | Ada tiga kursi.
Is there a mosque near here? | Apakah ada masjid di dekat sini?$$ where key = 'there-is';
update grammars set contoh = $$I have finished my homework. | Saya sudah menyelesaikan PR saya.
She has never been to Bali. | Dia belum pernah ke Bali.
We have lived here for five years. | Kami sudah tinggal di sini selama lima tahun.$$ where key = 'present-perfect';
update grammars set contoh = $$I was sleeping when you called. | Saya sedang tidur ketika kamu menelepon.
They were studying at 8 p.m. | Mereka sedang belajar jam 8 malam.
She was cooking while I was reading. | Dia sedang memasak sementara saya sedang membaca.$$ where key = 'past-continuous';
update grammars set contoh = $$The rice is cooked by my mother. | Nasi itu dimasak oleh ibu saya.
This mosque was built in 1990. | Masjid ini dibangun pada tahun 1990.
The letter will be sent tomorrow. | Surat itu akan dikirim besok.$$ where key = 'passive';
update grammars set contoh = $$If it rains, I will stay home. | Kalau hujan, saya akan tinggal di rumah.
If you study, you will pass. | Kalau kamu belajar, kamu akan lulus.
If I were rich, I would build a school. | Seandainya saya kaya, saya akan membangun sekolah.$$ where key = 'conditional';
update grammars set contoh = $$I enjoy reading books. | Saya senang membaca buku.
She wants to learn English. | Dia ingin belajar bahasa Inggris.
He is good at swimming. | Dia pandai berenang.$$ where key = 'gerund-infinitive';

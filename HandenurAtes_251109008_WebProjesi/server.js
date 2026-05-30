const express = require('express');
const mysql = require('mysql2');
const session = require('express-session');
const path = require('path');
const app = express();

const db = mysql.createConnection({ //Hocam veritabı bağlantısı için createConnection kullandım
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'bkkk_db'
});

db.connect((err) => {
    if (err) throw err;
    console.log('MySQL Bağlandı.');
});

app.use(express.urlencoded({ extended: true })); 
app.use(express.static('public'));  
app.use(session({
    secret: 'bkkkk-gizli-anahtar',
    resave: false,
    saveUninitialized: true
}));
app.set('view engine', 'ejs');

app.use((req, res, next) => {
    res.locals.kullanici = req.session.kullanici || null;
    next();
});

app.get('/', (req, res) => { res.render('index'); });
app.get('/hakkimizda', (req, res) => { res.render('hakkımızda'); });
app.get('/iletisim', (req, res) => { res.render('iletisim'); });
app.get('/kayitol', (req, res) => { res.render('kayitol'); });

app.get('/urunlistesi', (req, res) => {   //Hocam veritanından kitapları çekip urunlistesi sayfasında göstermek için kullandım.
    db.query('SELECT * FROM 251109008_kitaplar', (err, results) => {
        if (err) res.send('Veritabanı hatası');
        else res.render('urunlistesi', { 
            kitaplar: results });
    });
});

app.post('/giris', (req, res) => {
    const { email, sifre } = req.body;
    db.query('SELECT * FROM 251109008_kullanicilar WHERE email = ? AND sifre = ?', [email, sifre], (err, results) => {
        if (results.length > 0) {
            req.session.kullanici = results[0];
            res.redirect(email.endsWith('@bkkk.com') ? '/admin' : '/');
        } else {
            res.send('<script>alert("Hatalı giriş!"); window.location.href="/kayitol";</script>');
        }
    });
});

app.post('/kayit-ol', (req, res) => {  
    const { isim, email, sifre } = req.body;
    const rol = email.endsWith('@bkkk.com') ? 'admin' : 'user'; // Hocam burada admin paneline erişmek için sadece @bkkk.com uzantılı eposta adreslerine izin veriyorum.
    
    db.query('INSERT INTO 251109008_kullanicilar (isim, email, sifre, rol) VALUES (?, ?, ?, ?)', 
    [isim, email, sifre, rol], (err) => {
        if (err) {
            // Hata kontrolü
            if (err.code === 'ER_DUP_ENTRY') {
                return res.send('<script>alert("Bu e-posta adresi zaten kayıtlı!"); window.location.href="/kayitol";</script>');
            }
            return res.send('<script>alert("Bir hata oluştu: ' + err.message + '"); window.location.href="/kayitol";</script>');
        }
        res.send('<script>alert("Kayıt başarılı! Şimdi giriş yapabilirsiniz."); window.location.href="/kayitol";</script>');
    });
});

app.get('/admin', (req, res) => {
    if (req.session.kullanici && req.session.kullanici.email.endsWith('@bkkk.com')) {
        const sql = `
            SELECT m.*, k.isim as gonderen_isim 
            FROM 251109008_mesajlar m 
            LEFT JOIN 251109008_kullanicilar k ON m.kullanici_id = k.id
        `;
        
        db.query('SELECT * FROM 251109008_kitaplar', (err, kitaplar) => {
            db.query(sql, (err, mesajlar) => {
                res.render('admin', { kitaplar: kitaplar, mesajlar: mesajlar }); // Hocam hem kitapları hem mesajları admin paneline göndermek için res.render kullanıyorum
            });
        });
    } else {
        res.redirect('/');
    }
});


app.post('/api/251109008/kitap-ekle', (req, res) => {
    const { kitap_adi, yazar, yayin_tarihi, sayfa_sayisi, fiyat, link } = req.body;
    db.query('INSERT INTO 251109008_kitaplar (kitap_adi, yazar, yayin_tarihi, sayfa_sayisi, fiyat, link) VALUES (?, ?, ?, ?, ?, ?)',  //Hocam burada admin panelinden eklenen kitap bilgileirini veritabanına eklemek için kullandım.
    [kitap_adi, yazar, yayin_tarihi, sayfa_sayisi, fiyat, link], () => { res.redirect('/admin'); });
});

app.post('/api/251109008/kitap-guncelle/:id', (req, res) => {
    const { kitap_adi, yazar, yayin_tarihi, sayfa_sayisi, fiyat } = req.body;
    db.query('UPDATE 251109008_kitaplar SET kitap_adi=?, yazar=?, yayin_tarihi=?, sayfa_sayisi=?, fiyat=? WHERE id=?', 
    [kitap_adi, yazar, yayin_tarihi, sayfa_sayisi, fiyat, req.params.id], () => { res.redirect('/admin'); });
});

app.post('/api/251109008/kitap-sil/:id', (req, res) => {
    db.query('DELETE FROM 251109008_kitaplar WHERE id = ?', [req.params.id], () => { res.redirect('/admin'); });
});

app.get('/logout', (req, res) => { 
    req.session.destroy(); 
    res.redirect('/'); 
});

app.post('/mesaj-gonder', (req, res) => {
    const { isim, email, cinsiyet, konu, mesaj } = req.body;
    
    const k_id = req.session.kullanici ? req.session.kullanici.id : null; // Hocam eğer kullanıcı giriş yapmışsa id,sini alıyoruz yapmamışsa null gönderiyoruz

    db.query('INSERT INTO 251109008_mesajlar (isim, email, cinsiyet, konu, mesaj, kullanici_id) VALUES (?, ?, ?, ?, ?, ?)', 
    [isim, email, cinsiyet, konu, mesaj, k_id], (err) => {
        if (err) {
            console.error(err);
            res.send('<script>alert("Hata oluştu."); window.location.href="/iletisim";</script>');
        } else {
            res.send('<script>alert("Mesajınız iletildi!"); window.location.href="/iletisim";</script>');
        }
    });
});

app.listen(3000, () => { console.log('Sunucu http://localhost:3000 portunda çalışıyor'); }); //Hocam localhost:3000 portunda sunucuyu başlatıyorum.
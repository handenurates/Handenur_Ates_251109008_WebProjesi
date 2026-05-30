### Kitap Kulübü Yönetim Sistemi Full Stack Web Sitesi

### Projenin bilgisayarınızda çalışması için aşağıdaki yazılımların kurulu olması gerekmektedir.
- XAMPP: Apache ve MySQL sunucularını çalıştırmak için.
- Node.js: Uygulamanın sunucu tarafını çalıştırmak için.
- VS Code: Projeyi çalıştırmak için önerilen kod editörü.

### KURULUM
1) Proje dosyalarını bilgisayarınıza indirin ve klasörü VS Code ile açın.

2) XAMPP kontrol panelini açın
    - Apache ve MySQL servislerini start butonuna tıklayarak başlatın.

3) http://localhost/phpmyadmin adresine gidin, bkkk_db adında boş bir veritabanı oluşturun.
    - Projeyi kurmak için bkkk_db.sql dosyasını phpMyAdmin üzerinden veritabanınıza İçe Aktar yapmanız yeterlidir.

4) İsterseniz tarayıcı üzerinden git indirerek Git Bash üzerinden isterseniz de direkt terminal üzerinden bu kodları tek tek girip çalıştırın:
    - npm init -y
    - npm install mysql2 express express-session
    Bunları çalıştırdıktan sonra sunucuyu çalıştırabilirsiniz:
    - node server.js

5) Tarayıcınızdan http://localhost:3000  adresine giderek siteye ulaşabilirsiniz.

# Özellikler #
- @bkkk.com uzantılı e-postalar otomatik olarak admin yetkisine sahip olur.
- Admin panelinden kitap ekleme, silme ve güncelleme işlemlerini yapabilir; iletişim formundan gönderilen mesajları görebilirsiniz.

# İletişim e-postası kurulumu

İletişim formunun alıcı ve Gmail kimlik bilgileri yalnızca Firebase Secret
Manager'da tutulur. Değerleri Flutter kaynak koduna veya `.env` dosyasına
eklemeyin.

Gmail hesabında iki adımlı doğrulamayı etkinleştirip bir **Uygulama Parolası**
oluşturun. Ardından proje kökünde aşağıdaki komutları çalıştırın; Firebase CLI
her değeri görünmeden girmenizi ister:

```sh
firebase functions:secrets:set CONTACT_EMAIL_USER --project myfin-mobile-2026
firebase functions:secrets:set CONTACT_EMAIL_APP_PASSWORD --project myfin-mobile-2026
firebase functions:secrets:set CONTACT_RECIPIENT_EMAIL --project myfin-mobile-2026
firebase deploy --only functions:myFinContact --project myfin-mobile-2026
```

- `CONTACT_EMAIL_USER`: Mesajı gönderecek Gmail hesabı.
- `CONTACT_EMAIL_APP_PASSWORD`: Gmail'in oluşturduğu 16 karakterli uygulama
  parolası; normal hesap parolasını kullanmayın.
- `CONTACT_RECIPIENT_EMAIL`: Form mesajlarının ulaşacağı gizli alıcı adresi.

Dağıtımdan sonra oturum açmış bir test kullanıcısıyla Ayarlar → Bize Ulaşın
ekranından deneme mesajı gönderin. Gmail'de mesaja **Yanıtla** seçildiğinde
kullanıcının formda belirttiği adres açılır.

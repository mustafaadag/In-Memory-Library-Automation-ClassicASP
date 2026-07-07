<%@ Language=VBScript CodePage=65001 %>
<% Option Explicit %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kütüphane Giriş</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h1>📚 Kütüphane Otomasyonu</h1>
        <%
            If Session("Kitaplar") = "" Then
                Session("Kitaplar") = "Nutuk;Mustafa Kemal Atatürk;1927;Tarih|Sefiller;Victor Hugo;1862;Roman|Suç ve Ceza;Dostoyevski;1866;Roman"
            End If
        %>
        
        <div style="background: #f9f9f9; padding: 20px; border-radius: 8px; border: 1px solid #eee;">
            <h3 style="margin-top:0;">Kitap Ara</h3>
            <form action="ara.asp" method="post">
                <input type="text" name="txtAnahtar" placeholder="Kitap veya Yazar Adı giriniz..." required>
                <input type="submit" value="🔍 Kitap Ara">
            </form>
        </div>
        
        <br>
        <a href="ekle.asp" class="btn btn-add">+ Yeni Kitap Ekle</a>
    </div>
</body>
</html>
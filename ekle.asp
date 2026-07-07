<%@ Language=VBScript CodePage=65001 %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kitap Ekle</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h2>Yeni Kitap Ekle</h2>
        <form action="eklekaydet.asp" method="post">
            
            <label>Kitap Adı:</label>
            <input type="text" name="txtAd" placeholder="Örn: Sefiller">
            
            <label>Yazar Adı (En az 4 karakter):</label>
            <input type="text" name="txtYazar" placeholder="Örn: Victor Hugo">
            
            <label>Yıl (1950-2025):</label>
            <input type="number" name="txtYil" placeholder="2020">
            
            <label>Tür:</label>
            <select name="txtTur">
                <option value="Roman">Roman</option>
                <option value="Tarih">Tarih</option>
                <option value="Bilim">Bilim</option>
                <option value="Şiir">Şiir</option>
                <option value="Kişisel Gelişim">Kişisel Gelişim</option>
            </select>
            
            <br><br>
            <input type="submit" value="Kaydet" class="btn-add">
        </form>
        
        <a href="index.asp" class="btn btn-back" style="margin-top:10px; display:block; text-align:center;">İptal / Geri Dön</a>
    </div>
</body>
</html>
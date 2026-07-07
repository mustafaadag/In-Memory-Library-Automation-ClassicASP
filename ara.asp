<%@ Language=VBScript CodePage=65001 %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Arama Sonuçları</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h2>Arama Sonuçları</h2>
        
        <%
        Dim anahtar, tumVeri, kitaplarDizisi, kitapDetay, i, bulunanSayisi
        anahtar = Request.Form("txtAnahtar")
        anahtar = LCase(anahtar) 
        tumVeri = Session("Kitaplar")
        
        If tumVeri = "" Then
            Response.Write "<p>Sistemde kayıtlı kitap yok.</p>"
        Else
            kitaplarDizisi = Split(tumVeri, "|")
            bulunanSayisi = 0
            
            Response.Write "<table><thead><tr><th>Kitap Adı</th><th>Yazar</th><th>İşlemler</th></tr></thead><tbody>"
            
            For i = 0 To UBound(kitaplarDizisi)
                kitapDetay = Split(kitaplarDizisi(i), ";")
                Dim arananMetin
                arananMetin = LCase(kitapDetay(0) & " " & kitapDetay(1))
                
                If InStr(arananMetin, anahtar) > 0 Then
                    bulunanSayisi = bulunanSayisi + 1
                    Response.Write "<tr>"
                    Response.Write "<td><strong>" & kitapDetay(0) & "</strong></td>"
                    Response.Write "<td>" & kitapDetay(1) & "</td>"
                    Response.Write "<td>"
                    Response.Write "<a href='detay.asp?id=" & i & "' class='btn btn-sm'>Detay</a> "
                    Response.Write "<a href='sil.asp?id=" & i & "' class='btn btn-sm btn-del' onclick=""return confirm('Silmek istiyor musunuz?');"">Sil</a>"
                    Response.Write "</td></tr>"
                End If
            Next
            
            Response.Write "</tbody></table>"
            
            If bulunanSayisi = 0 Then 
                Response.Write "<div style='padding:15px; background:#ffebee; color:#c62828; border-radius:5px;'>Aradığınız kriterlere uygun kitap bulunamadı.</div>"
            End If
        End If
        %>
        <br><br>
        <a href="index.asp" class="btn btn-back">Ana Sayfaya Dön</a>
        <a href="ekle.asp" class="btn btn-add">Yeni Kitap Ekle</a>
    </div>
</body>
</html>

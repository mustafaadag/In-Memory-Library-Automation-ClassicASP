<%@ Language=VBScript CodePage=65001 %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kitap Detayı</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <h2>📖 Kitap Kartı</h2>
        <%
        Dim id, tumVeri, kitaplarDizisi, kitapDetay, secilenKitap
        id = Request.QueryString("id")
        
        tumVeri = Session("Kitaplar")
        kitaplarDizisi = Split(tumVeri, "|")
        
        If IsNumeric(id) And id <> "" Then
            If CInt(id) <= UBound(kitaplarDizisi) Then
                secilenKitap = kitaplarDizisi(id)
                kitapDetay = Split(secilenKitap, ";")
                
                Response.Write "<div style='background:#f1faff; padding:20px; border-left: 5px solid #3498db;'>"
                Response.Write "<h3 style='margin:0; color:#2980b9;'>" & kitapDetay(0) & "</h3>"
                Response.Write "<p><strong>Yazar:</strong> " & kitapDetay(1) & "</p>"
                Response.Write "<p><strong>Basım Yılı:</strong> " & kitapDetay(2) & "</p>"
                Response.Write "<p><strong>Türü:</strong> <span style='background:#ddd; padding:2px 8px; border-radius:4px;'>" & kitapDetay(3) & "</span></p>"
                
                Response.Write "<hr>"
                Response.Write "<p><small><i>Sistem Kodu: " & Left(kitapDetay(0), 3) & "-" & Mid(kitapDetay(2), 3, 2) & "</i></small></p>"
                Response.Write "</div>"
            Else
                Response.Write "<p>Geçersiz Kitap ID.</p>"
            End If
        Else
            Response.Write "<p>Hatalı İstek.</p>"
        End If
        %>
        <br>
        <a href="index.asp" class="btn btn-back">Listeye Dön</a>
    </div>
</body>
</html>
<%@ Language=VBScript CodePage=65001 %>
<%
    Dim ad, yazar, yil, tur, hataMesaji
    hataMesaji = ""
    
    ' Form verilerini al
    ad = Trim(Request.Form("txtAd"))
    yazar = Trim(Request.Form("txtYazar"))
    yil = Request.Form("txtYil")
    tur = Request.Form("txtTur")
    
    ' --- DOĞRULAMA (VALIDATION) ---
    
    ' 1. Kitap adı boş olmamalı
    If ad = "" Then
        hataMesaji = "Kitap adı boş bırakılamaz."
    End If
    
    ' 2. Yazar adı en az 4 karakter olmalı (Len kullanımı)
    If Len(yazar) < 4 Then
        hataMesaji = "Yazar adı en az 4 karakter olmalıdır."
    End If
    
    ' 3. Yıl 1950-2025 arası olmalı (IsNumeric ve Karar Yapıları)
    If IsNumeric(yil) Then
        If CInt(yil) < 1950 Or CInt(yil) > 2025 Then
            hataMesaji = "Yıl 1950 ile 2025 arasında olmalıdır."
        End If
    Else
        hataMesaji = "Yıl sayısal olmalıdır."
    End If
    
    ' --- KAYIT İŞLEMİ ---
    
    If hataMesaji <> "" Then
        ' Hata varsa geri gönder
        Response.Write "<h3>Hata: " & hataMesaji & "</h3>"
        Response.Write "<a href='ekle.asp'>Geri Dön ve Düzelt</a>"
    Else
        ' Veriyi formatla: Sistem ayırıcılarını (| ve ;) kullanıcı girdisinden temizle (Replace kullanımı)
        ad = Replace(ad, ";", "")
        ad = Replace(ad, "|", "")
        yazar = Replace(yazar, ";", "")
        
        Dim yeniKayit
        yeniKayit = ad & ";" & yazar & ";" & yil & ";" & tur
        
        ' Sessiondaki stringe ekle (Dinamik dizi mantığı: String birleştirme)
        If Session("Kitaplar") = "" Then
            Session("Kitaplar") = yeniKayit
        Else
            Session("Kitaplar") = Session("Kitaplar") & "|" & yeniKayit
        End If
        
        Response.Write "<h3>Kayıt Başarılı!</h3>"
        Response.Write "<p>Yönlendiriliyorsunuz...</p>"
        Response.AddHeader "REFRESH", "2;URL=index.asp"
    End If
%>
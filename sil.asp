<%@ Language=VBScript CodePage=65001 %>
<%
    Dim id, tumVeri, kitaplarDizisi, yeniVeri, i
    
    id = Request.QueryString("id")
    tumVeri = Session("Kitaplar")
    
    If tumVeri <> "" And IsNumeric(id) Then
        kitaplarDizisi = Split(tumVeri, "|")
        yeniVeri = ""
        
        ' Döngü ile diziyi gez, silinecek ID haricindekileri yeni stringe ekle
        For i = 0 To UBound(kitaplarDizisi)
            If i <> CInt(id) Then
                If yeniVeri = "" Then
                    yeniVeri = kitaplarDizisi(i)
                Else
                    yeniVeri = yeniVeri & "|" & kitaplarDizisi(i)
                End If
            End If
        Next
        
        ' Session'ı güncelle
        Session("Kitaplar") = yeniVeri
    End If
    
    ' Geri yönlendir
    Response.Redirect "index.asp"
%>
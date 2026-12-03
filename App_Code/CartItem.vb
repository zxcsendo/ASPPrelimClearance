<Serializable()>
Public Class CartItem
    Public Property Id As String
    Public Property Name As String
    Public Property Category As String
    Public Property Price As Decimal
    Public Property Qty As Integer
    Public Property ImagePath As String
    Public Property Size As String

    Public ReadOnly Property LineKey As String
        Get
            Return Id & "|" & If(Size, "")
        End Get
    End Property

    Public ReadOnly Property DisplayName As String
        Get
            If String.IsNullOrEmpty(Size) Then Return Name
            Return Name & " · " & Size
        End Get
    End Property

    Public ReadOnly Property LineTotal As Decimal
        Get
            Return Price * Qty
        End Get
    End Property

    Public ReadOnly Property LineTotalText As String
        Get
            Return "P" & LineTotal.ToString("0.00")
        End Get
    End Property

    Public ReadOnly Property HasImage As Boolean
        Get
            Return Not String.IsNullOrEmpty(ImagePath)
        End Get
    End Property
End Class

Public Class MenuItemRow
    Public Property Name As String
    Public Property Price As Decimal

    Public ReadOnly Property ArgKey As String
        Get
            Return Name & "|" & Price.ToString()
        End Get
    End Property
End Class

Public Class CatRow
    Public Property Name As String
    Public Property Code As String
End Class


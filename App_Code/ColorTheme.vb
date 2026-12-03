Imports System.Collections.Generic
Imports System.Linq
Imports System.Text.RegularExpressions

''' <summary>
''' Builds Ordering glow/theme colors from a shoe "Shown" colorway string
''' e.g. "Black/Volt/White" → "#111111|#CEFF00|#F4F4F4"
''' </summary>
Public NotInheritable Class ColorTheme
    Private Sub New()
    End Sub

    Private Shared ReadOnly Map As New Dictionary(Of String, String)(StringComparer.OrdinalIgnoreCase) From {
        {"black", "#111111"},
        {"white", "#F4F4F4"},
        {"volt", "#CEFF00"},
        {"volt yellow", "#CEFF00"},
        {"yellow", "#F5D000"},
        {"gold", "#C9A227"},
        {"university gold", "#F0A12A"},
        {"metallic gold", "#C9A227"},
        {"gold leaf", "#E8B923"},
        {"silver", "#C0C0C0"},
        {"metallic silver", "#C0C0C0"},
        {"aluminum", "#9AA8C7"},
        {"grey", "#9AA0A6"},
        {"gray", "#9AA0A6"},
        {"cool grey", "#9AA0A6"},
        {"iron grey", "#3F444A"},
        {"wolf grey", "#9AA0A6"},
        {"pink", "#FF2D95"},
        {"pinksicle", "#FF2D6F"},
        {"pink blast", "#FF2D95"},
        {"medium soft pink", "#F2A7C2"},
        {"coral", "#E8A07A"},
        {"coral chalk", "#E8A07A"},
        {"orange", "#FF6B3D"},
        {"orange frost", "#FF6B3D"},
        {"red", "#E11D2E"},
        {"blue", "#3B82F6"},
        {"hydrogen blue", "#B8E0F0"},
        {"navy", "#1E3A5F"},
        {"green", "#2F6B3A"},
        {"camo green", "#4A5C3A"},
        {"teal", "#1FA8A0"},
        {"dusty cactus", "#1FA8A0"},
        {"cream", "#F2EBE0"},
        {"cream ii", "#C5B4A2"},
        {"sail", "#F2EBE0"},
        {"sesame", "#C9B59A"},
        {"phantom", "#E8E0D5"},
        {"light orewood brown", "#C9B59A"},
        {"orewood brown", "#C9B59A"},
        {"alabaster", "#F2EDE4"},
        {"brown", "#7D5233"},
        {"beige", "#D4C4A8"},
        {"purple", "#7C3AED"},
        {"maroon", "#7A1F2B"},
        {"ivory", "#FFFFF0"}
    }

    Public Shared Function FromShown(shown As String) As String
        Dim parts = ParseParts(shown)
        If parts.Count = 0 Then Return ""

        Dim colors As New List(Of String)
        For Each p In parts
            Dim hex = Resolve(p)
            If hex.Length = 0 Then Continue For
            ' Keep order from Shown; allow near-duplicates only if we still need slots
            If Not colors.Any(Function(c) String.Equals(c, hex, StringComparison.OrdinalIgnoreCase)) Then
                colors.Add(hex)
            End If
            If colors.Count >= 3 Then Exit For
        Next

        If colors.Count = 0 Then Return ""
        ' If Shown only resolved to 1 color, still build a 3-stop theme around it
        If colors.Count = 1 Then
            Dim baseHex As String = colors(0)
            colors.Add(ShiftColor(baseHex, 40))
            colors.Add(ShiftColor(baseHex, -35))
        ElseIf colors.Count = 2 Then
            colors.Add(ShiftColor(colors(0), 25))
        End If
        Return colors(0) & "|" & colors(1) & "|" & colors(2)
    End Function

    Private Shared Function ParseParts(shown As String) As List(Of String)
        Dim list As New List(Of String)
        Dim raw As String = If(shown, "").Trim()
        If raw.Length = 0 Then Return list

        ' Prefer Nike-style separators first: Black/Volt/White or Black | Volt
        For Each chunk In Regex.Split(raw, "[/|,]+")
            Dim t = Regex.Replace(chunk.Trim(), "\s+", " ")
            If t.Length > 0 Then list.Add(t)
        Next

        ' If no separators, try splitting known color tokens out of the phrase
        If list.Count <= 1 Then
            Dim extracted = ExtractKnownColors(raw)
            If extracted.Count > 1 Then Return extracted
        End If
        Return list
    End Function

    Private Shared Function ExtractKnownColors(raw As String) As List(Of String)
        Dim found As New List(Of String)
        Dim keys = Map.Keys.OrderByDescending(Function(k) k.Length).ToList()
        Dim lower As String = raw.ToLowerInvariant()
        Dim used As New HashSet(Of Integer)
        For Each key In keys
            Dim idx As Integer = lower.IndexOf(key, StringComparison.Ordinal)
            While idx >= 0
                Dim overlap As Boolean = False
                For i As Integer = idx To idx + key.Length - 1
                    If used.Contains(i) Then overlap = True : Exit For
                Next
                If Not overlap Then
                    found.Add(raw.Substring(idx, key.Length))
                    For i As Integer = idx To idx + key.Length - 1
                        used.Add(i)
                    Next
                    If found.Count >= 3 Then Return found
                    Exit While
                End If
                idx = lower.IndexOf(key, idx + 1, StringComparison.Ordinal)
            End While
        Next
        Return found
    End Function

    Private Shared Function Resolve(token As String) As String
        Dim t As String = If(token, "").Trim()
        If t.Length = 0 Then Return ""
        Dim hit As String = Nothing
        If Map.TryGetValue(t, hit) Then Return hit

        ' Longest key match contained in token (e.g. "Metallic Silver")
        Dim bestKey As String = ""
        For Each kv In Map.OrderByDescending(Function(x) x.Key.Length)
            If t.Equals(kv.Key, StringComparison.OrdinalIgnoreCase) OrElse
               t.IndexOf(kv.Key, StringComparison.OrdinalIgnoreCase) >= 0 Then
                If kv.Key.Length > bestKey.Length Then
                    bestKey = kv.Key
                    hit = kv.Value
                End If
            End If
        Next
        If hit IsNot Nothing Then Return hit

        Return HashColor(t)
    End Function

    Private Shared Function ShiftColor(hex As String, delta As Integer) As String
        Dim h As String = If(hex, "").Trim().TrimStart("#"c)
        If h.Length <> 6 Then Return If(hex, "#888888")
        Dim r As Integer = Math.Max(0, Math.Min(255, Convert.ToInt32(h.Substring(0, 2), 16) + delta))
        Dim g As Integer = Math.Max(0, Math.Min(255, Convert.ToInt32(h.Substring(2, 2), 16) + delta))
        Dim b As Integer = Math.Max(0, Math.Min(255, Convert.ToInt32(h.Substring(4, 2), 16) + CInt(delta * 0.8)))
        Return "#" & r.ToString("X2") & g.ToString("X2") & b.ToString("X2")
    End Function

    Private Shared Function HashColor(text As String) As String
        Dim h As Integer = 0
        For Each ch In text.ToLowerInvariant()
            h = (h * 33) Xor AscW(ch)
        Next
        Dim r As Integer = 80 + (Math.Abs(h) Mod 140)
        Dim g As Integer = 80 + (Math.Abs(h \ 7) Mod 140)
        Dim b As Integer = 80 + (Math.Abs(h \ 13) Mod 140)
        Return "#" & r.ToString("X2") & g.ToString("X2") & b.ToString("X2")
    End Function
End Class

Imports System.Collections.Generic
Imports System.Drawing
Imports System.Drawing.Drawing2D
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Linq

''' <summary>
''' Makes solid / near-edge backgrounds transparent for inventory uploads.
''' Always outputs PNG with alpha.
''' </summary>
Public NotInheritable Class ImageBg
    Private Sub New()
    End Sub

    Public Shared Function MakeTransparentPng(sourcePath As String, destPath As String) As Boolean
        If String.IsNullOrEmpty(sourcePath) OrElse Not File.Exists(sourcePath) Then Return False
        Try
            Using src As New Bitmap(sourcePath)
                Using outBmp As Bitmap = ProcessBitmap(src)
                    Dim dir As String = Path.GetDirectoryName(destPath)
                    If Not String.IsNullOrEmpty(dir) AndAlso Not Directory.Exists(dir) Then
                        Directory.CreateDirectory(dir)
                    End If
                    outBmp.Save(destPath, ImageFormat.Png)
                End Using
            End Using
            Return True
        Catch
            Return False
        End Try
    End Function

    Public Shared Function MakeTransparentPngFromStream(input As Stream, destPath As String) As Boolean
        If input Is Nothing Then Return False
        Try
            Using src As New Bitmap(input)
                Using outBmp As Bitmap = ProcessBitmap(src)
                    Dim dir As String = Path.GetDirectoryName(destPath)
                    If Not String.IsNullOrEmpty(dir) AndAlso Not Directory.Exists(dir) Then
                        Directory.CreateDirectory(dir)
                    End If
                    outBmp.Save(destPath, ImageFormat.Png)
                End Using
            End Using
            Return True
        Catch
            Return False
        End Try
    End Function

    Private Shared Function ProcessBitmap(src As Bitmap) As Bitmap
        ' Work on a 32bpp ARGB copy
        Dim bmp As New Bitmap(src.Width, src.Height, PixelFormat.Format32bppArgb)
        Using g As Graphics = Graphics.FromImage(bmp)
            g.Clear(Color.Transparent)
            g.DrawImage(src, 0, 0, src.Width, src.Height)
        End Using

        ' Light frame strip (screenshots sometimes have thin borders)
        Dim crop As Integer = Math.Max(1, Math.Min(bmp.Width, bmp.Height) \ 80)
        If crop > 0 AndAlso bmp.Width > crop * 2 AndAlso bmp.Height > crop * 2 Then
            Dim cropped As New Bitmap(bmp.Width - crop * 2, bmp.Height - crop * 2, PixelFormat.Format32bppArgb)
            Using g As Graphics = Graphics.FromImage(cropped)
                g.DrawImage(bmp, New Rectangle(0, 0, cropped.Width, cropped.Height),
                            New Rectangle(crop, crop, cropped.Width, cropped.Height), GraphicsUnit.Pixel)
            End Using
            bmp.Dispose()
            bmp = cropped
        End If

        Dim w As Integer = bmp.Width
        Dim h As Integer = bmp.Height
        Dim samples As Color() = {
            bmp.GetPixel(2, 2),
            bmp.GetPixel(w - 3, 2),
            bmp.GetPixel(2, h - 3),
            bmp.GetPixel(w - 3, h - 3)
        }

        Dim blackish As Integer = samples.Where(Function(c) c.R < 40 AndAlso c.G < 40 AndAlso c.B < 40).Count()
        Dim isBlack As Boolean = blackish >= 3
        Dim avgR As Integer = CInt(samples.Average(Function(c) CDbl(c.R)))
        Dim avgG As Integer = CInt(samples.Average(Function(c) CDbl(c.G)))
        Dim avgB As Integer = CInt(samples.Average(Function(c) CDbl(c.B)))

        ' Pass 1: global key for flat black / light backgrounds
        For y As Integer = 0 To h - 1
            For x As Integer = 0 To w - 1
                Dim c As Color = bmp.GetPixel(x, y)
                If isBlack Then
                    If c.R < 48 AndAlso c.G < 48 AndAlso c.B < 48 Then
                        bmp.SetPixel(x, y, Color.Transparent)
                    ElseIf c.R < 70 AndAlso c.G < 70 AndAlso c.B < 70 AndAlso (Math.Max(c.R, Math.Max(c.G, c.B)) - Math.Min(c.R, Math.Min(c.G, c.B)) < 12) Then
                        Dim a As Integer = Math.Max(0, Math.Min(255, (Math.Max(c.R, Math.Max(c.G, c.B)) - 40) * 6))
                        bmp.SetPixel(x, y, Color.FromArgb(a, c.R, c.G, c.B))
                    End If
                Else
                    Dim dist As Integer = (Math.Abs(CInt(c.R) - avgR) + Math.Abs(CInt(c.G) - avgG) + Math.Abs(CInt(c.B) - avgB)) \ 3
                    Dim mx As Integer = Math.Max(c.R, Math.Max(c.G, c.B))
                    Dim mn As Integer = Math.Min(c.R, Math.Min(c.G, c.B))
                    If dist < 28 AndAlso (mx - mn) < 28 AndAlso mx > 170 Then
                        bmp.SetPixel(x, y, Color.Transparent)
                    ElseIf dist < 40 AndAlso (mx - mn) < 20 AndAlso mx > 200 Then
                        bmp.SetPixel(x, y, Color.Transparent)
                    End If
                End If
            Next
        Next

        ' Pass 2: flood from edges for leftover bg pockets
        Dim visited(w * h - 1) As Boolean
        Dim stack As New Stack(Of Point)()
        For x As Integer = 0 To w - 1
            stack.Push(New Point(x, 0))
            stack.Push(New Point(x, h - 1))
        Next
        For y As Integer = 0 To h - 1
            stack.Push(New Point(0, y))
            stack.Push(New Point(w - 1, y))
        Next

        While stack.Count > 0
            Dim p As Point = stack.Pop()
            If p.X < 0 OrElse p.Y < 0 OrElse p.X >= w OrElse p.Y >= h Then Continue While
            Dim idx As Integer = p.Y * w + p.X
            If visited(idx) Then Continue While
            visited(idx) = True
            Dim c As Color = bmp.GetPixel(p.X, p.Y)
            If Not IsBgPixel(c, isBlack, avgR, avgG, avgB) Then Continue While
            bmp.SetPixel(p.X, p.Y, Color.Transparent)
            stack.Push(New Point(p.X + 1, p.Y))
            stack.Push(New Point(p.X - 1, p.Y))
            stack.Push(New Point(p.X, p.Y + 1))
            stack.Push(New Point(p.X, p.Y - 1))
        End While

        ' Pass 3: trim fringe touching transparency
        For pass As Integer = 1 To 2
            Dim kill As New List(Of Point)()
            For y As Integer = 0 To h - 1
                For x As Integer = 0 To w - 1
                    Dim c As Color = bmp.GetPixel(x, y)
                    If c.A = 0 Then Continue For
                    Dim nearT As Boolean = False
                    For Each d In {New Point(1, 0), New Point(-1, 0), New Point(0, 1), New Point(0, -1)}
                        Dim nx As Integer = x + d.X
                        Dim ny As Integer = y + d.Y
                        If nx >= 0 AndAlso ny >= 0 AndAlso nx < w AndAlso ny < h AndAlso bmp.GetPixel(nx, ny).A = 0 Then
                            nearT = True
                            Exit For
                        End If
                    Next
                    If Not nearT Then Continue For
                    Dim mx As Integer = Math.Max(c.R, Math.Max(c.G, c.B))
                    Dim mn As Integer = Math.Min(c.R, Math.Min(c.G, c.B))
                    If isBlack AndAlso c.R < 60 AndAlso c.G < 60 AndAlso c.B < 60 Then
                        kill.Add(New Point(x, y))
                    ElseIf (Not isBlack) AndAlso mx > 190 AndAlso (mx - mn) < 25 Then
                        kill.Add(New Point(x, y))
                    End If
                Next
            Next
            For Each p In kill
                bmp.SetPixel(p.X, p.Y, Color.Transparent)
            Next
        Next

        ' Crop to opaque content + pad
        Dim minX As Integer = w, minY As Integer = h, maxX As Integer = -1, maxY As Integer = -1
        For y As Integer = 0 To h - 1
            For x As Integer = 0 To w - 1
                If bmp.GetPixel(x, y).A > 0 Then
                    If x < minX Then minX = x
                    If y < minY Then minY = y
                    If x > maxX Then maxX = x
                    If y > maxY Then maxY = y
                End If
            Next
        Next

        If maxX < minX OrElse maxY < minY Then
            Return bmp
        End If

        Dim cw As Integer = maxX - minX + 1
        Dim ch As Integer = maxY - minY + 1
        Dim pad As Integer = 10
        Dim canvas As New Bitmap(cw + pad * 2, ch + pad * 2, PixelFormat.Format32bppArgb)
        Using g As Graphics = Graphics.FromImage(canvas)
            g.Clear(Color.Transparent)
            g.DrawImage(bmp, New Rectangle(pad, pad, cw, ch),
                        New Rectangle(minX, minY, cw, ch), GraphicsUnit.Pixel)
        End Using
        bmp.Dispose()

        ' Cap size for shop tiles
        Const maxSide As Integer = 512
        If canvas.Width > maxSide OrElse canvas.Height > maxSide Then
            Dim scale As Double = Math.Min(maxSide / CDbl(canvas.Width), maxSide / CDbl(canvas.Height))
            Dim nw As Integer = Math.Max(1, CInt(Math.Round(canvas.Width * scale)))
            Dim nh As Integer = Math.Max(1, CInt(Math.Round(canvas.Height * scale)))
            Dim scaled As New Bitmap(nw, nh, PixelFormat.Format32bppArgb)
            Using g As Graphics = Graphics.FromImage(scaled)
                g.InterpolationMode = InterpolationMode.HighQualityBicubic
                g.Clear(Color.Transparent)
                g.DrawImage(canvas, 0, 0, nw, nh)
            End Using
            canvas.Dispose()
            Return scaled
        End If

        Return canvas
    End Function

    Private Shared Function IsBgPixel(c As Color, isBlack As Boolean, avgR As Integer, avgG As Integer, avgB As Integer) As Boolean
        If c.A = 0 Then Return True
        If isBlack Then
            Return c.R < 55 AndAlso c.G < 55 AndAlso c.B < 55
        End If
        Dim dist As Integer = Math.Abs(CInt(c.R) - avgR) + Math.Abs(CInt(c.G) - avgG) + Math.Abs(CInt(c.B) - avgB)
        Dim mx As Integer = Math.Max(c.R, Math.Max(c.G, c.B))
        Dim mn As Integer = Math.Min(c.R, Math.Min(c.G, c.B))
        Return dist < 90 AndAlso (mx - mn) < 35 AndAlso mx > 160
    End Function
End Class

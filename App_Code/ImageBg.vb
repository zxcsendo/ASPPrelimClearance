Imports System.Collections.Generic
Imports System.Drawing
Imports System.Drawing.Drawing2D
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Linq

''' <summary>
''' Gentle studio-background cleanup for inventory uploads.
''' Edge-connected flood only + texture guard so white midsoles / mesh stay intact.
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
        Dim bmp As New Bitmap(src.Width, src.Height, PixelFormat.Format32bppArgb)
        Using g As Graphics = Graphics.FromImage(bmp)
            g.CompositingMode = CompositingMode.SourceCopy
            g.InterpolationMode = InterpolationMode.HighQualityBicubic
            g.Clear(Color.Transparent)
            g.DrawImage(src, 0, 0, src.Width, src.Height)
        End Using

        Dim w As Integer = bmp.Width
        Dim h As Integer = bmp.Height
        If w < 8 OrElse h < 8 Then Return bmp

        ' Sample a thicker corner patch so one bright pixel doesn't skew avg
        Dim samples As New List(Of Color)()
        For Each corner In {
            New Point(0, 0), New Point(w - 5, 0), New Point(0, h - 5), New Point(w - 5, h - 5)
        }
            For dy As Integer = 0 To 4
                For dx As Integer = 0 To 4
                    Dim x As Integer = Math.Min(w - 1, Math.Max(0, corner.X + dx))
                    Dim y As Integer = Math.Min(h - 1, Math.Max(0, corner.Y + dy))
                    samples.Add(bmp.GetPixel(x, y))
                Next
            Next
        Next

        Dim blackish As Integer = samples.Where(Function(c) c.R < 45 AndAlso c.G < 45 AndAlso c.B < 45).Count()
        Dim isBlack As Boolean = blackish >= CInt(samples.Count * 0.65)
        Dim avgR As Integer = CInt(samples.Average(Function(c) CDbl(c.R)))
        Dim avgG As Integer = CInt(samples.Average(Function(c) CDbl(c.G)))
        Dim avgB As Integer = CInt(samples.Average(Function(c) CDbl(c.B)))

        ' Edge-only flood. Texture guard blocks tunneling into quilted / mesh areas.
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
            If HasProductTexture(bmp, p.X, p.Y, w, h) Then Continue While

            bmp.SetPixel(p.X, p.Y, Color.Transparent)
            stack.Push(New Point(p.X + 1, p.Y))
            stack.Push(New Point(p.X - 1, p.Y))
            stack.Push(New Point(p.X, p.Y + 1))
            stack.Push(New Point(p.X, p.Y - 1))
        End While

        ' One light fringe pass — only near-exact studio bg next to already-clear pixels
        Dim kill As New List(Of Point)()
        For y As Integer = 1 To h - 2
            For x As Integer = 1 To w - 2
                Dim c As Color = bmp.GetPixel(x, y)
                If c.A = 0 Then Continue For
                Dim nearT As Boolean =
                    bmp.GetPixel(x + 1, y).A = 0 OrElse bmp.GetPixel(x - 1, y).A = 0 OrElse
                    bmp.GetPixel(x, y + 1).A = 0 OrElse bmp.GetPixel(x, y - 1).A = 0
                If Not nearT Then Continue For
                If HasProductTexture(bmp, x, y, w, h) Then Continue For
                If IsExactBgFringe(c, isBlack, avgR, avgG, avgB) Then
                    kill.Add(New Point(x, y))
                End If
            Next
        Next
        For Each p In kill
            bmp.SetPixel(p.X, p.Y, Color.Transparent)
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
        Dim pad As Integer = 12
        Dim canvas As New Bitmap(cw + pad * 2, ch + pad * 2, PixelFormat.Format32bppArgb)
        Using g As Graphics = Graphics.FromImage(canvas)
            g.CompositingMode = CompositingMode.SourceCopy
            g.InterpolationMode = InterpolationMode.HighQualityBicubic
            g.PixelOffsetMode = PixelOffsetMode.HighQuality
            g.Clear(Color.Transparent)
            g.DrawImage(bmp, New Rectangle(pad, pad, cw, ch),
                        New Rectangle(minX, minY, cw, ch), GraphicsUnit.Pixel)
        End Using
        bmp.Dispose()

        ' Keep more detail than before (was 512)
        Const maxSide As Integer = 900
        If canvas.Width > maxSide OrElse canvas.Height > maxSide Then
            Dim scale As Double = Math.Min(maxSide / CDbl(canvas.Width), maxSide / CDbl(canvas.Height))
            Dim nw As Integer = Math.Max(1, CInt(Math.Round(canvas.Width * scale)))
            Dim nh As Integer = Math.Max(1, CInt(Math.Round(canvas.Height * scale)))
            Dim scaled As New Bitmap(nw, nh, PixelFormat.Format32bppArgb)
            Using g As Graphics = Graphics.FromImage(scaled)
                g.CompositingMode = CompositingMode.SourceCopy
                g.InterpolationMode = InterpolationMode.HighQualityBicubic
                g.PixelOffsetMode = PixelOffsetMode.HighQuality
                g.SmoothingMode = SmoothingMode.HighQuality
                g.Clear(Color.Transparent)
                g.DrawImage(canvas, 0, 0, nw, nh)
            End Using
            canvas.Dispose()
            Return scaled
        End If

        Return canvas
    End Function

    ''' <summary>True when neighborhood looks textured (stitching, mesh, logos) — keep it.</summary>
    Private Shared Function HasProductTexture(bmp As Bitmap, x As Integer, y As Integer, w As Integer, h As Integer) As Boolean
        Dim sum As Integer = 0
        Dim sumSq As Long = 0
        Dim n As Integer = 0
        For dy As Integer = -1 To 1
            For dx As Integer = -1 To 1
                Dim nx As Integer = x + dx
                Dim ny As Integer = y + dy
                If nx < 0 OrElse ny < 0 OrElse nx >= w OrElse ny >= h Then Continue For
                Dim c As Color = bmp.GetPixel(nx, ny)
                If c.A = 0 Then Continue For
                Dim lum As Integer = (CInt(c.R) * 3 + CInt(c.G) * 6 + CInt(c.B)) \ 10
                sum += lum
                sumSq += lum * lum
                n += 1
            Next
        Next
        If n < 4 Then Return False
        Dim mean As Double = sum / CDbl(n)
        Dim variance As Double = (sumSq / CDbl(n)) - (mean * mean)
        ' Quilted panels / mesh usually sit well above flat studio bg
        Return variance > 85.0
    End Function

    Private Shared Function IsBgPixel(c As Color, isBlack As Boolean, avgR As Integer, avgG As Integer, avgB As Integer) As Boolean
        If c.A = 0 Then Return True
        Dim mx As Integer = Math.Max(c.R, Math.Max(c.G, c.B))
        Dim mn As Integer = Math.Min(c.R, Math.Min(c.G, c.B))
        Dim sat As Integer = mx - mn
        Dim dist As Integer = (Math.Abs(CInt(c.R) - avgR) + Math.Abs(CInt(c.G) - avgG) + Math.Abs(CInt(c.B) - avgB)) \ 3

        If isBlack Then
            ' Dark studio — only nearly-black flat pixels
            Return c.R < 42 AndAlso c.G < 42 AndAlso c.B < 42 AndAlso sat < 12 AndAlso dist < 18
        End If

        ' Light studio — very tight match so white midsoles / uppers survive
        Return dist < 14 AndAlso sat < 12 AndAlso mx > 200
    End Function

    Private Shared Function IsExactBgFringe(c As Color, isBlack As Boolean, avgR As Integer, avgG As Integer, avgB As Integer) As Boolean
        Dim mx As Integer = Math.Max(c.R, Math.Max(c.G, c.B))
        Dim mn As Integer = Math.Min(c.R, Math.Min(c.G, c.B))
        Dim sat As Integer = mx - mn
        Dim dist As Integer = (Math.Abs(CInt(c.R) - avgR) + Math.Abs(CInt(c.G) - avgG) + Math.Abs(CInt(c.B) - avgB)) \ 3
        If isBlack Then
            Return c.R < 36 AndAlso c.G < 36 AndAlso c.B < 36 AndAlso sat < 10 AndAlso dist < 12
        End If
        Return dist < 10 AndAlso sat < 10 AndAlso mx > 210
    End Function
End Class

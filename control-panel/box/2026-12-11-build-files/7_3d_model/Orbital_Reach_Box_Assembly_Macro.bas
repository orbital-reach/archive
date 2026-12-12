' ============================================================================
'  Orbital Reach control box - full assembly builder            SolidWorks VBA
'
'  Builds every part from sketches + extrudes + cuts, saves each as a .SLDPRT
'  in a folder "Orbital_Reach_Box_SW" next to this macro, then makes the
'  assembly Orbital_Reach_Control_Box.SLDASM with every part in place.
'
'  HOW TO RUN: Tools > Macro > New (save as Orbital_Reach_Box.swp), delete
'  everything in the editor, paste this whole file, click inside "Sub main()", then press F5.
'  It takes a minute or two and opens ~22 part windows; that's normal.
'
'  Coordinates (SolidWorks): X = width (student's left -> right),
'  Y = up, Z = depth (back board -> student side). Inputs below are inches.
' ============================================================================
Option Explicit
Dim swApp As SldWorks.SldWorks
Dim Part As SldWorks.ModelDoc2
Dim fm As SldWorks.FeatureManager
Dim sm As SldWorks.SketchManager
Dim curName As String, outDir As String
Dim savedPaths As New Collection
Dim failed As String
Dim curStep As String
Dim inMain As Boolean
Const TILT_TH As Double = 0.08343     ' panel slope, radians (4.78 deg)
Const TILT_Y As Double = 4.28077     ' height of the panel's back-bottom edge, in
Const TILT_Z As Double = 0.22        ' panel back edge sits against the back board, in
Const IN2M As Double = 0.0254

Sub AssemblyOnly()       ' run this if the parts were already made and only the assembly is needed
    Set swApp = Application.SldWorks
    Set savedPaths = New Collection: failed = ""
    On Error GoTo Stopped
    BuildAssembly
    If failed = "" Then MsgBox "Assembly saved in:" & vbCrLf & outDir Else MsgBox "Assembly saved, but:" & vbCrLf & failed
    Exit Sub
Stopped:
    MsgBox "The macro stopped." & vbCrLf & "Step: " & curStep & vbCrLf & "Error " & Err.Number & ": " & Err.Description
End Sub

Sub main()
    inMain = True
    Set swApp = Application.SldWorks
    Set savedPaths = New Collection: failed = "": curStep = "start"
    On Error GoTo Stopped
    outDir = swApp.GetCurrentMacroPathFolder & "\Orbital_Reach_Box_SW\"
    If Dir(outDir, vbDirectory) = "" Then MkDir outDir
    Dim oldPrompt As Boolean
    oldPrompt = swApp.GetUserPreferenceToggle(swUserPreferenceToggle_e.swInputDimValOnCreate)
    swApp.SetUserPreferenceToggle swUserPreferenceToggle_e.swInputDimValOnCreate, False

    Call NewPart("Side_Wall_Left")
    Call SketchOn(3)
    Call Poly(Array(-0.22000, 0.00000, -15.18616, 0.00000, -15.18616, 3.02923, -0.22000, 4.28077))
    Call Extrude(0.22000, 0.00000, "Side_Wall_Left")
    Call SketchOn(3): Call Circ(-2.22000, 2.00000, 2.75591)
    Call CutThrough("Grommet hole (70 mm)")
    SavePart
    Call NewPart("Side_Wall_Right")
    Call SketchOn(3)
    Call Poly(Array(-0.22000, 0.00000, -15.18616, 0.00000, -15.18616, 3.02923, -0.22000, 4.28077))
    Call Extrude(0.22000, 18.78000, "Side_Wall_Right")
    SavePart
    Call NewPart("Front_Board")
    Call SketchOn(1): Call Rect(0, 0, 19.00000, 3.25000)
    Call Extrude(0.22000, 15.18616, "Front board")
    Call SketchOn(1)
    Call Circ(4.10000, 1.10000, 0.5)
    Call Circ(7.70000, 1.10000, 0.5)
    Call Circ(11.30000, 1.10000, 0.5)
    Call Circ(14.90000, 1.10000, 0.5)
    Call CutThrough("Air holes")
    SavePart
    Call NewPart("Back_Board")
    Call SketchOn(1): Call Rect(0, 0, 19.00000, 4.50000)
    Call Extrude(0.22000, 0, "Back board")
    Call SketchOn(1): Call Circ(16.00000, 2.25000, 3.14961)
    Call Circ(14.59252, 0.84252, 0.17717)
    Call Circ(14.59252, 3.65748, 0.17717)
    Call Circ(17.40748, 0.84252, 0.17717)
    Call Circ(17.40748, 3.65748, 0.17717)
    Call CutThrough("Fan hole + screw holes")
    SavePart
    Call NewPart("Fan_80mm")
    Call SketchOn(1): Call Rect(14.42520, 0.67520, 17.57480, 3.82480)
    Call Extrude(0.98425, 0.22000, "Fan frame")
    Call SketchOn(1): Call Circ(16.00000, 2.25000, 2.99213)
    Call CutThrough("Fan opening")
    Call SketchOn(1): Call Circ(16.00000, 2.25000, 1.10236)
    Call Extrude(0.98425, 0.22000, "Fan hub")
    SavePart
    Call NewPart("Control_Panel")
    Call SketchOn(2): Call Rect(0, -15, 19.00000, 0)
    Call Extrude(0.22000, 0.00000, "Control_Panel plate")
    Call SketchOn(2)
    Call Circ(1.74200, -1.40800, 0.50000)
    Call Circ(6.11200, -1.21100, 0.31500)
    Call Circ(7.68700, -1.21100, 0.31500)
    Call Circ(9.26200, -1.21100, 0.31500)
    Call Circ(10.83700, -1.21100, 0.31500)
    Call Circ(12.41200, -1.21100, 0.31500)
    Call Circ(7.09700, -2.70700, 0.75000)
    Call Circ(10.40400, -2.70700, 0.75000)
    Call Circ(14.85000, -4.25000, 1.12500)
    Call Circ(1.82100, -2.70700, 0.50000)
    Call Circ(3.82100, -2.70700, 0.31500)
    Call Circ(1.82100, -4.16400, 0.50000)
    Call Circ(3.82100, -4.16400, 0.31500)
    Call Circ(1.82100, -5.62100, 0.50000)
    Call Circ(3.82100, -5.62100, 0.31500)
    Call Circ(1.82100, -7.07700, 0.50000)
    Call Circ(3.82100, -7.07700, 0.31500)
    Call Circ(1.82100, -8.53400, 0.50000)
    Call Circ(3.82100, -8.53400, 0.31500)
    Call Circ(13.55300, -6.63400, 0.75000)
    Call Circ(13.55300, -8.60300, 0.75000)
    Call Circ(6.61000, -11.41000, 0.75000)
    Call Circ(6.61000, -13.01000, 0.75000)
    Call Circ(3.25900, -12.21000, 0.27000)
    Call Circ(12.81700, -11.41000, 0.75000)
    Call Circ(12.81700, -13.01000, 0.75000)
    Call Circ(16.00000, -7.65000, 1.25000)
    Call Circ(9.77900, -12.21000, 1.25000)
    Call Circ(15.78900, -12.21000, 1.25000)
    Call Circ(5.44700, -10.03000, 0.18750)
    Call Circ(13.55300, -10.03000, 0.18750)
    Call CutThrough("Round holes")
    Call SketchOn(2)
    Call Rect(4.70000, -5.24800, 6.70000, -4.49800)
    Call Rect(4.70000, -7.03900, 6.70000, -6.28900)
    Call Rect(4.70000, -8.83000, 6.70000, -8.08000)
    Call Rect(7.55300, -4.99800, 9.55300, -4.74800)
    Call Rect(7.55300, -6.78900, 9.55300, -6.53900)
    Call Rect(7.55300, -8.58000, 9.55300, -8.33000)
    Call Rect(10.96700, -5.37300, 11.96700, -4.37300)
    Call Rect(10.96700, -7.16400, 11.96700, -6.16400)
    Call Rect(10.96700, -8.95500, 11.96700, -7.95500)
    Call CutThrough("Rectangular cut-outs")
    Call TiltAndPlace(0.08343, 4.28077, 0.22000)
    SavePart
    Call NewPart("Acrylic_Overlay")
    Call SketchOn(2): Call Rect(0, -15, 19.00000, 0)
    Call Extrude(0.11800, 0.22000, "Acrylic_Overlay plate")
    Call SketchOn(2)
    Call Circ(1.74200, -1.40800, 1.02360)
    Call Circ(6.11200, -1.21100, 0.47240)
    Call Circ(7.68700, -1.21100, 0.47240)
    Call Circ(9.26200, -1.21100, 0.47240)
    Call Circ(10.83700, -1.21100, 0.47240)
    Call Circ(12.41200, -1.21100, 0.47240)
    Call Circ(7.09700, -2.70700, 1.02360)
    Call Circ(10.40400, -2.70700, 1.02360)
    Call Circ(14.85000, -4.25000, 2.44100)
    Call Circ(3.82100, -2.70700, 0.47240)
    Call Circ(3.82100, -4.16400, 0.47240)
    Call Circ(3.82100, -5.62100, 0.47240)
    Call Circ(3.82100, -7.07700, 0.47240)
    Call Circ(3.82100, -8.53400, 0.47240)
    Call Circ(13.55300, -6.63400, 1.02360)
    Call Circ(13.55300, -8.60300, 1.02360)
    Call Circ(6.61000, -11.41000, 1.02360)
    Call Circ(6.61000, -13.01000, 1.02360)
    Call Circ(3.25900, -12.21000, 1.02360)
    Call Circ(12.81700, -11.41000, 1.02360)
    Call Circ(12.81700, -13.01000, 1.02360)
    Call Circ(16.00000, -7.65000, 1.25000)
    Call Circ(9.77900, -12.21000, 1.25000)
    Call Circ(15.78900, -12.21000, 1.25000)
    Call Circ(5.44700, -10.03000, 0.21880)
    Call Circ(13.55300, -10.03000, 0.21880)
    Call CutThrough("Round holes")
    Call SketchOn(2)
    Call Rect(0.27100, -3.15970, 2.62100, -2.25420)
    Call Rect(0.27100, -4.61670, 2.62100, -3.71120)
    Call Rect(0.27100, -6.07370, 2.62100, -5.16820)
    Call Rect(0.27100, -7.52970, 2.62100, -6.62420)
    Call Rect(0.27100, -8.98670, 2.62100, -8.08120)
    Call Rect(7.55300, -4.99800, 9.55300, -4.74800)
    Call Rect(7.55300, -6.78900, 9.55300, -6.53900)
    Call Rect(7.55300, -8.58000, 9.55300, -8.33000)
    Call Rect(10.75830, -5.58160, 12.17560, -4.16430)
    Call Rect(10.75830, -7.37260, 12.17560, -5.95530)
    Call Rect(10.75830, -9.16360, 12.17560, -7.74630)
    Call CutThrough("Rectangular cut-outs")
    Call TiltAndPlace(0.08343, 4.28077, 0.22000)
    SavePart
    Call NewPart("Cross_Strip")
    Call SketchOn(1): Call Rect(0.22000, 2.90159, 18.78000, 3.40159)
    Call Extrude(1.00000, 9.73345, "Cross_Strip")
    SavePart
    Call NewPart("Rail_Back")
    Call SketchOn(1): Call Rect(0.22000, 1.00000, 18.78000, 1.75000)
    Call Extrude(0.75000, 4.37500, "Rail_Back")
    SavePart
    Call NewPart("Rail_Back_Block_L")
    Call SketchOn(1): Call Rect(0.22000, 0.00000, 0.97000, 1.00000)
    Call Extrude(1.50000, 4.00000, "Rail_Back_Block_L")
    SavePart
    Call NewPart("Rail_Back_Block_R")
    Call SketchOn(1): Call Rect(18.03000, 0.00000, 18.78000, 1.00000)
    Call Extrude(1.50000, 4.00000, "Rail_Back_Block_R")
    SavePart
    Call NewPart("Rail_Front")
    Call SketchOn(1): Call Rect(0.22000, 1.00000, 18.78000, 1.75000)
    Call Extrude(0.75000, 11.37500, "Rail_Front")
    SavePart
    Call NewPart("Rail_Front_Block_L")
    Call SketchOn(1): Call Rect(0.22000, 0.00000, 0.97000, 1.00000)
    Call Extrude(1.50000, 11.00000, "Rail_Front_Block_L")
    SavePart
    Call NewPart("Rail_Front_Block_R")
    Call SketchOn(1): Call Rect(18.03000, 0.00000, 18.78000, 1.00000)
    Call Extrude(1.50000, 11.00000, "Rail_Front_Block_R")
    SavePart
    Call NewPart("Perfboard_1_4x8in")
    Call SketchOn(1): Call Rect(2.30000, 1.75000, 6.30000, 1.81250)
    Call Extrude(8.00000, 4.25000, "Perfboard_1_4x8in")
    SavePart
    Call NewPart("Perfboard_2_4x8in")
    Call SketchOn(1): Call Rect(6.55000, 1.75000, 10.55000, 1.81250)
    Call Extrude(8.00000, 4.25000, "Perfboard_2_4x8in")
    SavePart
    Call NewPart("Raspberry_Pi_3B")
    Call SketchOn(1): Call Rect(13.60000, 1.75000, 15.80472, 1.81250)
    Call Extrude(3.35000, 8.30000, "Raspberry_Pi_3B")
    Call SketchOn(1): Call Rect(13.70000, 1.81250, 15.72598, 2.41250)
    Call Extrude(0.80000, 8.30000, "Raspberry_Pi_3B 2")
    SavePart
    Call NewPart("Corner_Block_BL")
    Call SketchOn(1): Call Rect(0.22000, 0.00000, 1.22000, 4.17714)
    Call Extrude(1.00000, 0.22000, "Corner_Block_BL")
    SavePart
    Call NewPart("Corner_Block_BR")
    Call SketchOn(1): Call Rect(17.78000, 0.00000, 18.78000, 4.17714)
    Call Extrude(1.00000, 0.22000, "Corner_Block_BR")
    SavePart
    Call NewPart("Corner_Block_FL")
    Call SketchOn(1): Call Rect(0.22000, 0.00000, 1.22000, 3.00923)
    Call Extrude(1.00000, 14.18616, "Corner_Block_FL")
    SavePart
    Call NewPart("Corner_Block_FR")
    Call SketchOn(1): Call Rect(17.78000, 0.00000, 18.78000, 3.00923)
    Call Extrude(1.00000, 14.18616, "Corner_Block_FR")
    SavePart
    Call NewPart("Grommet_70mm")
    Call SketchOn(3): Call Circ(-2.22000, 2.00000, 3.14961): Call Circ(-2.22000, 2.00000, 2.16535)
    Call Extrude(0.06000, -0.06000, "Grommet outside flange")
    Call SketchOn(3): Call Circ(-2.22000, 2.00000, 2.75591): Call Circ(-2.22000, 2.00000, 2.16535)
    Call Extrude(0.22000, 0.00000, "Grommet body")
    Call SketchOn(3): Call Circ(-2.22000, 2.00000, 3.14961): Call Circ(-2.22000, 2.00000, 2.16535)
    Call Extrude(0.06000, 0.22000, "Grommet inside flange")
    SavePart

    BuildAssembly
    swApp.SetUserPreferenceToggle swUserPreferenceToggle_e.swInputDimValOnCreate, oldPrompt
    If failed = "" Then
        MsgBox "Done. Parts and assembly saved in:" & vbCrLf & outDir
    Else
        MsgBox "Done, but these steps need a look:" & vbCrLf & failed & vbCrLf & "Files are in:" & vbCrLf & outDir
    End If
    inMain = False
    Exit Sub
Stopped:
    inMain = False
    MsgBox "The macro stopped." & vbCrLf & "Part: " & curName & vbCrLf & "Step: " & curStep & vbCrLf & _
           "Error " & Err.Number & ": " & Err.Description & vbCrLf & vbCrLf & "Parts saved so far: " & savedPaths.Count
End Sub

' ---------------- part helpers ----------------
Private Sub NewPart(nm As String)
    Dim tmpl As String
    tmpl = swApp.GetDocumentTemplate(swDocumentTypes_e.swDocPART, "", 0, 0, 0)
    If tmpl = "" Then tmpl = swApp.GetUserPreferenceStringValue(swUserPreferenceStringValue_e.swDefaultTemplatePart)
    curName = nm: curStep = "open a new part (template: " & tmpl & ")"
    Set Part = swApp.NewDocument(tmpl, 0, 0, 0)
    If Part Is Nothing Then Err.Raise vbObjectError + 1, , "SolidWorks did not open a new part. Check Tools > Options > Default Templates."
    Set fm = Part.FeatureManager
    Set sm = Part.SketchManager
    curName = nm
End Sub

Private Sub SavePart()
    Dim e As Long, w As Long, p As String
    curStep = "save the part"
    Part.EditRebuild3
    p = outDir & curName & ".SLDPRT"
    Part.Extension.SaveAs p, 0, 1, Nothing, e, w
    savedPaths.Add p
End Sub

Private Function GetPlane(n As Integer) As SldWorks.Feature
    Dim f As SldWorks.Feature, k As Integer
    Set f = Part.FirstFeature
    Do While Not f Is Nothing
        If f.GetTypeName2 = "RefPlane" Then
            k = k + 1
            If k = n Then Set GetPlane = f: Exit Function
        End If
        Set f = f.GetNextFeature
    Loop
End Function

' 1 = Front Plane (x=X, y=Y)   2 = Top Plane (x=X, y=-Z)   3 = Right Plane (x=-Z, y=Y)
Private Sub SketchOn(n As Integer)
    Dim pl As SldWorks.Feature
    curStep = "start a sketch on plane " & n
    Part.ClearSelection2 True
    Set pl = GetPlane(n)
    If pl Is Nothing Then Err.Raise vbObjectError + 2, , "Could not find default plane #" & n & " in the part."
    pl.Select2 False, 0
    Set sm = Part.SketchManager: Set fm = Part.FeatureManager
    sm.InsertSketch True
    sm.AddToDB = True
End Sub

Private Sub Rect(x1 As Double, y1 As Double, x2 As Double, y2 As Double)
    sm.CreateCornerRectangle x1 * IN2M, y1 * IN2M, 0, x2 * IN2M, y2 * IN2M, 0
End Sub

Private Sub Circ(x As Double, y As Double, d As Double)
    sm.CreateCircleByRadius x * IN2M, y * IN2M, 0, d / 2 * IN2M
End Sub

Private Sub Poly(p As Variant)
    Dim i As Integer, n As Integer, j As Integer
    n = (UBound(p) + 1) / 2
    For i = 0 To n - 1
        j = (i + 1) Mod n
        sm.CreateLine p(2 * i) * IN2M, p(2 * i + 1) * IN2M, 0, p(2 * j) * IN2M, p(2 * j + 1) * IN2M, 0
    Next i
End Sub

Private Function CloseSketch() As SldWorks.Feature
    sm.AddToDB = False
    sm.InsertSketch True
    Set CloseSketch = Part.FeatureByPositionReverse(0)
End Function

' blind extrude along the sketch plane's normal, starting "offset" inches from the plane
Private Sub Extrude(depth As Double, offset As Double, nm As String)
    Dim sk As SldWorks.Feature, f As SldWorks.Feature, t0 As Long
    curStep = "extrude: " & nm
    Set sk = CloseSketch()
    If sk Is Nothing Then Err.Raise vbObjectError + 3, , "The sketch for this extrude was not created."
    Part.ClearSelection2 True: sk.Select2 False, 0
    If Abs(offset) > 0.000001 Then t0 = swStartConditions_e.swStartOffset Else t0 = swStartConditions_e.swStartSketchPlane
    Set f = fm.FeatureExtrusion2(True, False, False, swEndConditions_e.swEndCondBlind, 0, depth * IN2M, 0, _
        False, False, False, False, 0, 0, False, False, False, False, True, True, True, t0, Abs(offset) * IN2M, offset < 0)
    If f Is Nothing Then
        failed = failed & curName & ": " & nm & vbCrLf
    Else
        On Error Resume Next: f.Name = nm: sk.Name = nm & " sketch": On Error GoTo 0
    End If
End Sub

Private Sub CutThrough(nm As String)
    Dim sk As SldWorks.Feature, f As SldWorks.Feature, k As Integer
    curStep = "cut: " & nm
    Set sk = CloseSketch()
    If sk Is Nothing Then Err.Raise vbObjectError + 4, , "The sketch for this cut was not created."
    For k = 1 To 4
        Part.ClearSelection2 True: sk.Select2 False, 0
        On Error Resume Next
        Select Case k
        Case 1: Set f = fm.FeatureCut4(True, False, False, swEndConditions_e.swEndCondThroughAllBoth, 0, 0.01, 0.01, False, False, False, False, 0.0174532925199433, 0.0174532925199433, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
        Case 2: Set f = fm.FeatureCut4(True, False, False, swEndConditions_e.swEndCondThroughAll, 0, 0.01, 0.01, False, False, False, False, 0.0174532925199433, 0.0174532925199433, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
        Case 3: Set f = fm.FeatureCut4(True, False, True, swEndConditions_e.swEndCondThroughAll, 0, 0.01, 0.01, False, False, False, False, 0.0174532925199433, 0.0174532925199433, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
        Case 4: Set f = fm.FeatureCut4(False, False, False, swEndConditions_e.swEndCondThroughAll, swEndConditions_e.swEndCondThroughAll, 0.01, 0.01, False, False, False, False, 0.0174532925199433, 0.0174532925199433, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
        End Select
        On Error GoTo 0
        If Not f Is Nothing Then Exit For
    Next k
    If f Is Nothing Then
        failed = failed & curName & ": " & nm & " (select " & sk.Name & " > Extruded Cut > Through All - Both)" & vbCrLf
    Else
        On Error Resume Next: f.Name = nm: sk.Name = nm & " sketch": On Error GoTo 0
    End If
End Sub

' tilt the flat panel/acrylic body about the X axis by theta (radians) so its front edge drops,
' then move its back-bottom corner to (0, y, z) inches
Private Sub TiltAndPlace(theta As Double, y As Double, z As Double)
    ' The panel and acrylic stay flat in their own part files.
    ' The assembly step tilts them 4.78 deg about the width axis and drops them onto the walls.
    curStep = "tilt the panel into place"
End Sub

Private Function MoveBody(dx As Double, dy As Double, dz As Double, rx As Double) As SldWorks.Feature
    Dim vB As Variant, sd As SldWorks.SelectData
    Part.ClearSelection2 True
    vB = Part.GetBodies2(swBodyType_e.swSolidBody, False)
    Set sd = Part.SelectionManager.CreateSelectData
    sd.Mark = 1
    vB(0).Select2 False, sd
    On Error Resume Next
    Set MoveBody = fm.InsertMoveCopyBody2(dx, dy, dz, 0, 0, 0, 0, rx, 0, 0, False, 1)
    On Error GoTo 0
    Part.ClearSelection2 True
End Function

' ---------------- assembly ----------------
Private Sub BuildAssembly()
    Dim tmpl As String, asm As SldWorks.ModelDoc2, ad As SldWorks.AssemblyDoc
    Dim comp As SldWorks.Component2, p As Variant, e As Long, w As Long
    Dim mu As SldWorks.MathUtility, tf As SldWorks.MathTransform
    Dim arr(15) As Double, a(15) As Double, bb As Variant, sg As Integer
    arr(0) = 1: arr(4) = 1: arr(8) = 1: arr(12) = 1          ' identity: part origin = assembly origin
    If swApp Is Nothing Then Set swApp = Application.SldWorks
    If outDir = "" Then outDir = swApp.GetCurrentMacroPathFolder & "\Orbital_Reach_Box_SW\"
    If savedPaths Is Nothing Then Set savedPaths = New Collection
    If savedPaths.Count = 0 Then                              ' run on its own: use the parts already saved
        Dim f As String
        f = Dir(outDir & "*.SLDPRT")
        Do While f <> ""
            savedPaths.Add outDir & f
            f = Dir()
        Loop
        If savedPaths.Count = 0 Then
            If inMain Then Err.Raise vbObjectError + 6, , "No parts were saved, so there is nothing to assemble."
            main                                              ' started here by mistake: build everything properly
            Exit Sub
        End If
    End If
    Set mu = swApp.GetMathUtility
    Dim pd As SldWorks.ModelDoc2, k As Variant, ft As SldWorks.Feature
    curStep = "open the saved parts"
    For Each p In savedPaths                                  ' parts must be open before they can be inserted
        Set pd = swApp.OpenDoc6(CStr(p), swDocumentTypes_e.swDocPART, swOpenDocOptions_e.swOpenDocOptions_Silent, "", e, w)
        If pd Is Nothing Then
            failed = failed & "Could not open " & p & vbCrLf
        ElseIf IsTilted(CStr(p)) Then                         ' older runs tilted the part itself: switch that off
            For Each k In Array("Tilt 4.78 deg", "Tilt correction", "Move into place")
                Set ft = pd.FeatureByName(CStr(k))
                If Not ft Is Nothing Then
                    pd.ClearSelection2 True
                    ft.Select2 False, 0
                    pd.EditSuppress2
                End If
            Next k
            pd.EditRebuild3
            pd.Save3 1, e, w
        End If
    Next p
    tmpl = swApp.GetDocumentTemplate(swDocumentTypes_e.swDocASSEMBLY, "", 0, 0, 0)
    If tmpl = "" Then tmpl = swApp.GetUserPreferenceStringValue(swUserPreferenceStringValue_e.swDefaultTemplateAssembly)
    curName = "(assembly)": curStep = "open a new assembly (template: " & tmpl & ")"
    Set asm = swApp.NewDocument(tmpl, 0, 0, 0)
    If asm Is Nothing Then Err.Raise vbObjectError + 5, , "SolidWorks did not open a new assembly. Check Tools > Options > Default Templates."
    Set ad = asm
    curStep = "insert the parts"
    For Each p In savedPaths
        Set comp = ad.AddComponent5(CStr(p), 0, "", False, "", 0, 0, 0)
        If comp Is Nothing Then
            failed = failed & "Assembly: could not insert " & p & vbCrLf
        Else
            If IsTilted(CStr(p)) Then
                ' tilt about the X (width) axis through the panel's back-bottom edge, then lift onto the walls
                For sg = 1 To -1 Step -2
                    a(0) = 1: a(1) = 0: a(2) = 0
                    a(3) = 0: a(4) = Cos(TILT_TH): a(5) = sg * Sin(TILT_TH)
                    a(6) = 0: a(7) = -sg * Sin(TILT_TH): a(8) = Cos(TILT_TH)
                    a(9) = 0: a(10) = TILT_Y * IN2M: a(11) = TILT_Z * IN2M
                    a(12) = 1
                    comp.Transform2 = mu.CreateTransform(a)
                    asm.EditRebuild3
                    bb = comp.GetBox(False, False)
                    If bb(4) < (TILT_Y + 0.8) * IN2M Then Exit For   ' front edge is down: correct way
                Next sg
            Else
                Set tf = mu.CreateTransform(arr)
                comp.Transform2 = tf
            End If
            asm.ClearSelection2 True
            comp.Select4 False, Nothing, False
            ad.FixComponent
        End If
    Next p
    asm.ClearSelection2 True
    asm.EditRebuild3
    asm.ShowNamedView2 "*Isometric", 7
    asm.ViewZoomtofit2
    asm.Extension.SaveAs outDir & "Orbital_Reach_Control_Box.SLDASM", 0, 1, Nothing, e, w
End Sub

Private Function IsTilted(path As String) As Boolean
    IsTilted = (InStr(1, path, "\Control_Panel.", vbTextCompare) > 0) Or (InStr(1, path, "\Acrylic_Overlay.", vbTextCompare) > 0)
End Function

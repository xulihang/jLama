B4J=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=10
@EndOfDesignText@
Sub Class_Globals
	Private engine As JavaObject
End Sub

'Initializes the object. You can add parameters to this method if needed.
Public Sub Initialize(modelPath As String)
	engine.InitializeNewInstance("com.xulihang.LamaInference",Array(modelPath))
End Sub

Public Sub inpaint(image As cvMat,mask As cvMat) As cvMat
	Dim jo As JavaObject = engine.RunMethod("inpaint",Array(image.JO,mask.JO))
	Return cv2.matJO2mat(jo)
End Sub
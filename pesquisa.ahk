#SingleInstance Force
run microsoft-edge:https://rewards.bing.com/?form=ML2X5U

FileRead, fileA, *P65001 lista_pesquisa.txt
fileB := StrSplit(fileA, ",")
Loop, % fileB.MaxIndex()
{
    fileC := fileB[A_Index]
    Text:="|<>*194$14.7k2210Ek680W08U2A1V0E8Q1wU0400U06"
    if (ok:=FindText(X:="wait", Y:=10, 655-150000, 960-150000, 655+150000, 960+150000, 0, 0, Text))
    {
        MsgBox, Insert: %fileC%
        FindText().Click(X+38, Y+1, "L")
        Sleep 500
        Send %fileC%
        Sleep 500
        Send {Enter} 
        Sleep 3000
        Send ^w
        Sleep 2500
        Send {F5}
        sleep 2000
    }
}
exit
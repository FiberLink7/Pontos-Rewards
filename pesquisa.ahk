#SingleInstance Force
;;run microsoft-edge:https://rewards.bing.com/?form=ML2X5U

FileRead, fileA, *P65001 lista_pesquisa.txt
fileB := StrSplit(fileA, ",")
Loop, % fileB.MaxIndex()
{
    fileC := fileB[A_Index]
    Text:="|<>*199$33.zzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzz000007zzbzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzzzzjzzzzxzzw"

    if (ok:=FindText(X:="wait", Y:=10, 115-150000, 116-150000, 115+150000, 116+150000, 0, 0, Text))
    {
        ;;MsgBox, Insert: %fileC%
        FindText().Click(X+552, Y+444, "L")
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
    Else
    {
        MsgBox Nao achou o Icone
        MsgBox fileC esta com: %fileC%
    }
}
exit
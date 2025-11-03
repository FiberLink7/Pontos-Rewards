#SingleInstance Force
;;run microsoft-edge:https://rewards.bing.com/?form=ML2X5U

FileRead, fileA, *P65001 lista_pesquisa.txt
fileB := StrSplit(fileA, ",")
Loop, % fileB.MaxIndex()
{
    fileC := fileB[A_Index]
    Text:="|<>*198$69.7k0000000001X0000000000E4003s00000S0k00FU00000U200240000040E00EnlsyMHU20024WNAn2S0k00FgP32MHE4003tzQMH2NXU00EA0v2MH7m0021U1MF6M0800E4G96An00U020yS7FuM02000000200000000000E0000000000200U"

    if (ok:=FindText(X:="wait", Y:=10, 682-150000, 516-150000, 682+150000, 516+150000, 0, 0, Text))
    {
        ;;MsgBox, Insert: %fileC%
        FindText().Click(X+20, Y+2, "L")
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
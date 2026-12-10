MODULE Module1
    ! Konveyorden kutu alip palete 3x3x3 dizme

    PERS tooldata MyNewTool:=[TRUE,[[0,0,15],[1,0,0,0]],[1,[0,0,1],[1,0,0,0],0,0,0]];
    ! Palet kosesi (ust yuzey). X: 1400 mm kenar, Y: 1000 mm kenar
    TASK PERS wobjdata wobjPalet:=[FALSE,TRUE,"",[[0,0,0],[1,0,0,0]],[[1691.315,-983.767,150],[0.771510,0,0,0.636217]]];

    CONST robtarget home:=[[1214.234,0,1642.5],[0.5,0,0.866025404,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    ! Konveyordeki alma noktasi (kutunun ust yuzeyi)
    CONST robtarget Target_10:=[[306.651,1196.937,970],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    ! Ilk kutunun merkezi, wobjPalet icinde
    CONST robtarget pIlk:=[[340,240,200],[0,0,1,0],[-1,0,-2,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    ! Paletin ustunde ara nokta (eksen acilari)
    CONST jointtarget jPaletUstu:=[[-9,22,11,0,57,-88],[9E9,9E9,9E9,9E9,9E9,9E9]];

    ! Kutu olculeri: 350 x 250 x 200 mm
    CONST num adimX:=360;
    CONST num adimY:=260;
    CONST num adimZ:=200;
    ! Yaklasma yuksekligi (kutu yuksekliginden buyuk olmali)
    CONST num yaklasma:=250;

VAR bool bZamanAsimi;    

    PROC main()
        Baslangic;
        FOR kat FROM 0 TO 2 DO
            FOR satir FROM 0 TO 2 DO
                FOR sutun FROM 0 TO 2 DO
                    KutuGetir;
                    KutuAl;
                    KutuBirak Offs(pIlk,sutun*adimX,satir*adimY,kat*adimZ);
                ENDFOR
            ENDFOR
        ENDFOR
        MoveJ home,v1000,fine,MyNewTool\WObj:=wobj0;
        TPWrite "27 kutu dizildi.";
        Stop;
    ENDPROC

    PROC Baslangic()
        Reset DO_Vakum;
        Reset DO_Motor;
        Reset DO_Kutu;
        ConfJ\Off;
        ConfL\Off;
        MoveJ home,v500,fine,MyNewTool\WObj:=wobj0;
    ENDPROC

    PROC KutuGetir()
        WaitDI DI_Sens,0;
        PulseDO\PLength:=0.2,DO_Kutu;
        WaitTime 0.2;
        Set DO_Motor;
        ! Sensor sinyali gelmezse 5.5 sn sonra yine devam eder
        WaitDI DI_Sens,1\MaxTime:=5.5\TimeFlag:=bZamanAsimi;
        IF bZamanAsimi TPWrite "UYARI: DI_Sens gelmedi, baglantiyi kontrol et";
        Reset DO_Motor;
        WaitTime 0.1;
    ENDPROC

    PROC KutuAl()
        MoveJ Offs(Target_10,15,0,yaklasma),v2500,z50,MyNewTool\WObj:=wobj0;
        MoveL Target_10,v500,fine,MyNewTool\WObj:=wobj0;
        Set DO_Vakum;
        WaitTime 0.2;
        MoveL Offs(Target_10,0,0,yaklasma),v2500,z20,MyNewTool\WObj:=wobj0;
    ENDPROC

    PROC KutuBirak(robtarget pYer)
        MoveAbsJ jPaletUstu,v2500,z50,MyNewTool\WObj:=wobj0;
        MoveJ Offs(pYer,0,0,yaklasma),v2500,z20,MyNewTool\WObj:=wobjPalet;
        MoveL pYer,v200,fine,MyNewTool\WObj:=wobjPalet;
        Reset DO_Vakum;
        WaitTime 0.3;
        MoveL Offs(pYer,0,0,yaklasma),v1000,z20,MyNewTool\WObj:=wobjPalet;
        MoveAbsJ jPaletUstu,v2500,z50,MyNewTool\WObj:=wobj0;
        ! Banda don ve yeni kutuyu orada bekle
        MoveJ Offs(Target_10,0,0,yaklasma),v2500,fine,MyNewTool\WObj:=wobj0;
    ENDPROC
ENDMODULE

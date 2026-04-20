pageextension 80288 ItemJnlPlannExt extends "Production Journal"

{
    layout
    {
        modify(Quantity)
        {
            Caption = 'Actual Quantity';
            trigger OnBeforeValidate()
            var
                pag: page 99000883;

            begin
                rec."Estimate Quantity" := Rec.Quantity;
                rec.Modify();
            end;
        }
        //ALUV-8-DP13Jan2026
        modify("Starting Time")
        {
            Visible = false;
        }
        modify("Ending Time")
        {
            Visible = false;
        }
        modify("Setup Time")
        {
            Visible = false;
        }
        addbefore("Run Time")
        {
            field("Start Time"; Rec."Start Time")
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnValidate()
                begin
                    RecalculateWorkedTime();//dp
                end;
            }
            field("End Time"; Rec."End Time")
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnValidate()
                begin
                    //    Rec.TestField("Start Time");

                    RecalculateWorkedTime();
                    if (Rec."Start Time" <> 0T) and (Rec."End Time" <> 0T) then begin
                        Rec.Validate("Total Worked Time", (Rec."End Time" - Rec."Start Time" + BreakDuration1));//ALUV-7-21Jan2026 add breakduration1
                        Rec.Validate("Total RunTime in minutes", (Rec."Total Worked Time" / 60000));
                        Rec.Modify()
                    end;


                    //ALUV-8-DP-13Jan2026 add setup time field
                end;


            }
            // field("Break Input"; BreakInputTxt)
            // field("Break Input"; BreakInputTxt)
            field("Down Time"; Rec."Down Time")//
            {
                ApplicationArea = All;
                Caption = 'Down Time';
                trigger OnValidate()
                var

                    BreakInputTxt: Text[100];
                begin

                    BreakDuration := ParseBreakTime(BreakInputTxt);
                    RecalculateWorkedTime();

                    If Rec."Start Time" <> 0T then begin
                        If BreakInputTxt <> '' then begin
                            Rec."Down Time" := BreakInputTxt;
                            Rec.Modify();
                        end;
                    end;
                end;
            }
            //ALUV-7-DP-18Jan2026--st
            field("Setup Time Calculation"; Rec."Setup Time Calculation")
            {
                ApplicationArea = All;
                Caption = 'Setups Time';
                trigger OnValidate()
                var
                    BreaksetupTimeTxt: Text[100];
                begin
                    //  Rec.TestField("Start Time");
                    // Rec.TestField("End Time");
                    BreakDuration1 := ParseBreakTime(BreaksetupTimeTxt);
                    RecalculateWorkedTime();

                    If BreaksetupTimeTxt <> '' then begin
                        Rec."Setup Time Calculation" := BreaksetupTimeTxt;
                        Rec.Modify();
                    end;
                end;
            }
            //ALUV-7-DP-18Jan2026--en


            /*
            field("Break Duration"; BreakDuration)
            {
                ApplicationArea = All;
                //Editable = false;
                Visible = false;
            }
            */
            field("Total Worked Time"; Rec."Total Worked Time")
            {
                ApplicationArea = All;
                Editable = false;
            }
            // field("Total RunTime in minutes"; TotalWorkedMinutes)
            field("Total RunTime in minutes"; Rec."Total RunTime in minutes")
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnValidate()
                begin
                    //  Rec."Run Time" := Rec."Total RunTime in minutes";
                    //   Rec.Modify();
                end;
            }

            field("Actual Quantity"; Rec."Actual Quantity")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Estimate Quantity"; Rec."Estimate Quantity")
            {
                ApplicationArea = all;
            }
            field("Prod QC Check"; Rec."Prod QC Check")
            {
                ApplicationArea = All;
            }


        }

    }


    actions
    {
        addafter(Dimensions)
        {
            action("Start_Time")
            {
                ApplicationArea = All;
                Caption = 'Start Time';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                //PromotedIsBig = true;
                //Visible = VisCompEP or VisCompDP;

                trigger OnAction()
                begin
                    // UpdateStartTime();

                    //StartTime := time;
                    Rec."Start Time" := time;
                    Rec.Modify(true);
                end;
            }
            action("End_Time")
            {
                ApplicationArea = All;
                Caption = 'End Time';
                Image = Stop;
                Promoted = true;
                PromotedCategory = Process;
                //PromotedIsBig = true;
                //Visible = VisCompEP or VisCompDP;

                trigger OnAction()
                begin
                    //  UpdateEndTime();
                    Rec."End Time" := Time;
                    Rec.Modify();

                    if (Rec."Start Time" <> 0T) and (Rec."End Time" <> 0T) then begin
                        Rec.Validate("Total Worked Time", (Rec."End Time" - Rec."Start Time" + Rec."Setup Time"));
                        Rec.Validate("Total RunTime in minutes", (Rec."Total Worked Time" / 60000));
                        Rec.Modify();
                    end;

                end;
            }
            //21jan26
            action(CalculateTime)
            {
                ApplicationArea = All;
                Caption = 'Calculate Time';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                //PromotedIsBig = true;
                //Visible = VisCompEP or VisCompDP;

                trigger OnAction()
                begin
                    // UpdateStartTime();

                    //StartTime := time;

                end;
            }

            //21jan26
            action(Workcenter_QC_Check)
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    WorkCenterQCChk: Record WorkCenter_QCCheck;
                    QCNo: Integer;
                    item: Record Item;
                    WC: Record "Work Center";
                    p: page "Sales Order";
                    QCSetup: Record "QC PlantMach WorkCenter Setup";
                    MachineNo: Code[20];
                begin
                    QCNo := QCNo + 1;
                    QCSetup.get();

                    WorkCenterQCChk.Reset();
                    IF WorkCenterQCChk.FindLast() then begin
                        QCNo := WorkCenterQCChk."QC No" + 1;
                    end;
                    //For Plant Production QC Check
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QcSetup."QC WorkCenter Plant Machine 1") then begin
                        If (Rec."Prod QC Check" = false) then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                            // WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If Not WorkCenterQCChk.FindFirst() then
                                repeat
                                    WorkCenterQCChk.Init();
                                    WorkCenterQCChk."QC No" := QCNo;
                                    WorkCenterQCChk."Line No." := Rec."Line No.";
                                    WorkCenterQCChk."Document No" := Rec."Document No.";
                                    WorkCenterQCChk."Document Type" := Rec."Document Type";
                                    WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                    WorkCenterQCChk."Item No." := Rec."Item No.";
                                    WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                    WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                    WorkCenterQCChk.Validate(Type, Rec.Type);
                                    WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                    WorkCenterQCChk."Work center Description" := Rec.Description;
                                    Commit();
                                    WorkCenterQCChk.Insert();
                                    QCNo := QCNo + 1;
                                until WorkCenterQCChk.next = 0;
                        end
                    end;
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QcSetup."QC WorkCenter Plant Machine 1") then begin
                        WorkCenterQCChk.Reset;
                        WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                        WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                        //WorkCenterQCChk.SetRange(Type, Rec.Type);
                        If WorkCenterQCChk.FindFirst() then
                            Page.Run(50288, WorkCenterQCChk)
                    end;

                    //For Paletizing QC Check
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QcSetup."QC WorkCenter Plant Machine 2") then begin
                        If (Rec."Prod QC Check" = false) then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                            // WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If Not WorkCenterQCChk.FindFirst() then
                                repeat
                                    WorkCenterQCChk.Init();
                                    WorkCenterQCChk."QC No" := QCNo;
                                    WorkCenterQCChk."Line No." := Rec."Line No.";
                                    WorkCenterQCChk."Document No" := Rec."Document No.";
                                    WorkCenterQCChk."Document Type" := Rec."Document Type";
                                    WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                    WorkCenterQCChk."Item No." := Rec."Item No.";
                                    WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                    WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                    WorkCenterQCChk.Validate(Type, Rec.Type);
                                    WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                    WorkCenterQCChk."Work center Description" := Rec.Description;
                                    Commit();
                                    WorkCenterQCChk.Insert();
                                    QCNo := QCNo + 1;
                                until WorkCenterQCChk.next = 0;
                        end
                    end;
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QCSetup."QC WorkCenter Plant Machine 2") then begin
                        WorkCenterQCChk.Reset;
                        WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                        WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                        //WorkCenterQCChk.SetRange(Type, Rec.Type);
                        If WorkCenterQCChk.FindFirst() then
                            Page.Run(50290, WorkCenterQCChk)
                    end;
                    //   end;


                    //For Printing QC Check
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QCSetup."QC WorkCenter Plant Machine 3") then begin
                        If (Rec."Prod QC Check" = false) then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                            // WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If Not WorkCenterQCChk.FindFirst() then
                                repeat
                                    WorkCenterQCChk.Init();
                                    WorkCenterQCChk."QC No" := QCNo;
                                    WorkCenterQCChk."Line No." := Rec."Line No.";
                                    WorkCenterQCChk."Document No" := Rec."Document No.";
                                    WorkCenterQCChk."Document Type" := Rec."Document Type";
                                    WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                    WorkCenterQCChk."Item No." := Rec."Item No.";
                                    WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                    WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                    WorkCenterQCChk.Validate(Type, Rec.Type);
                                    WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                    WorkCenterQCChk."Work center Description" := Rec.Description;
                                    Commit();
                                    WorkCenterQCChk.Insert();
                                    QCNo := QCNo + 1;
                                until WorkCenterQCChk.next = 0;
                        end
                    end;
                    If (Rec.Type = Rec.Type::"Work Center") AND (Rec."No." = QCSetup."QC WorkCenter Plant Machine 3") then begin
                        WorkCenterQCChk.Reset;
                        WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                        WorkCenterQCChk.SetRange("Work Center No.", Rec."No.");
                        //WorkCenterQCChk.SetRange(Type, Rec.Type);
                        If WorkCenterQCChk.FindFirst() then
                            Page.Run(50291, WorkCenterQCChk)
                    end;
                end;
            }

            action(OtherWorkcenters_QC_Check)
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    WorkCenterQCChk: Record WorkCenter_QCCheck;
                    QCNo: Integer;
                    item: Record Item;

                    WC: Record "Work Center";
                    p: page "Sales Order";
                    QCSetup: Record "Prod QC WorkCenter Setup";
                    QCPantMachWCSetup: Record "QC PlantMach WorkCenter Setup";
                    MachineNo: Code[20];
                begin

                    QCPantMachWCSetup.get();
                    QCNo := QCNo + 1;

                    WorkCenterQCChk.Reset();
                    IF WorkCenterQCChk.FindLast() then begin
                        QCNo := WorkCenterQCChk."QC No" + 1;
                    end;

                    QCSetup.Reset();
                    QCSetup.SetRange(QCSetup."Machine Center No", Rec."No.");
                    If QCSetup.FindFirst() then begin
                        MachineNo := QCSetup."QC WorkCenter Check Process";
                    end;


                    If (Rec.Type = Rec.Type::"Work Center") then begin

                        If MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 1" then begin
                            If (Rec."Prod QC Check" = false) then begin
                                WorkCenterQCChk.Reset;
                                WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                                WorkCenterQCChk.SetRange(WorkCenterQCChk."No.", Rec."No.");
                                // WorkCenterQCChk.SetRange(Type, Rec.Type);
                                If Not WorkCenterQCChk.FindFirst() then
                                    repeat
                                        WorkCenterQCChk.Init();
                                        WorkCenterQCChk."QC No" := QCNo;
                                        WorkCenterQCChk."Line No." := Rec."Line No.";
                                        WorkCenterQCChk."Document No" := Rec."Document No.";
                                        WorkCenterQCChk."Document Type" := Rec."Document Type";
                                        WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                        WorkCenterQCChk."Item No." := Rec."Item No.";
                                        WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                        WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                        WorkCenterQCChk.Validate(Type, Rec.Type);
                                        WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                        WorkCenterQCChk."Work center Description" := Rec.Description;
                                        WorkCenterQCChk."No." := Rec."No.";
                                        Commit();
                                        WorkCenterQCChk.Insert();
                                        QCNo := QCNo + 1;
                                    until WorkCenterQCChk.next = 0;
                            end;
                        end;

                        If (Rec.Type = Rec.Type::"Work Center") AND (MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 1") then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("No.", Rec."No.");
                            //WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If WorkCenterQCChk.FindFirst() then
                                Page.Run(50288, WorkCenterQCChk)
                        end;


                        //For Paletizing QC Check

                        If MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 2" then begin
                            If (Rec."Prod QC Check" = false) then begin
                                WorkCenterQCChk.Reset;
                                WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                                WorkCenterQCChk.SetRange("No.", Rec."No.");
                                // WorkCenterQCChk.SetRange(Type, Rec.Type);
                                If Not WorkCenterQCChk.FindFirst() then
                                    repeat
                                        WorkCenterQCChk.Init();
                                        WorkCenterQCChk."QC No" := QCNo;
                                        WorkCenterQCChk."Line No." := Rec."Line No.";
                                        WorkCenterQCChk."Document No" := Rec."Document No.";
                                        WorkCenterQCChk."Document Type" := Rec."Document Type";
                                        WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                        WorkCenterQCChk."Item No." := Rec."Item No.";
                                        WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                        WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                        WorkCenterQCChk.Validate(Type, Rec.Type);
                                        WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                        WorkCenterQCChk."Work center Description" := Rec.Description;
                                        WorkCenterQCChk."No." := Rec."No.";
                                        Commit();
                                        WorkCenterQCChk.Insert();
                                        QCNo := QCNo + 1;
                                    until WorkCenterQCChk.next = 0;
                            end
                        end;
                        If (Rec.Type = Rec.Type::"Work Center") AND (MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 2") then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("No.", Rec."No.");
                            //WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If WorkCenterQCChk.FindFirst() then
                                Page.Run(50290, WorkCenterQCChk)
                        end;



                        //For Printing QC Check

                        If MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 3" then begin
                            If (Rec."Prod QC Check" = false) then begin
                                WorkCenterQCChk.Reset;
                                WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                                WorkCenterQCChk.SetRange("No.", Rec."No.");
                                // WorkCenterQCChk.SetRange(Type, Rec.Type);
                                If Not WorkCenterQCChk.FindFirst() then
                                    repeat
                                        WorkCenterQCChk.Init();
                                        WorkCenterQCChk."QC No" := QCNo;
                                        WorkCenterQCChk."Line No." := Rec."Line No.";
                                        WorkCenterQCChk."Document No" := Rec."Document No.";
                                        WorkCenterQCChk."Document Type" := Rec."Document Type";
                                        WorkCenterQCChk."Entry Type" := Rec."Entry Type";
                                        WorkCenterQCChk."Item No." := Rec."Item No.";
                                        WorkCenterQCChk."Output Quantity" := Rec."Quantity (Base)";
                                        WorkCenterQCChk."Posting Date" := Rec."Posting Date";
                                        WorkCenterQCChk.Validate(Type, Rec.Type);
                                        WorkCenterQCChk."Work Center No." := Rec."Work Center No.";
                                        WorkCenterQCChk."Work center Description" := Rec.Description;
                                        WorkCenterQCChk."No." := Rec."No.";
                                        Commit();
                                        WorkCenterQCChk.Insert();
                                        QCNo := QCNo + 1;
                                    until WorkCenterQCChk.next = 0;
                            end
                        end;
                        If (Rec.Type = Rec.Type::"Work Center") AND (MachineNo = QCPantMachWCSetup."QC WorkCenter Plant Machine 3") then begin
                            WorkCenterQCChk.Reset;
                            WorkCenterQCChk.setrange("Document No", Rec."Document No.");
                            WorkCenterQCChk.SetRange("No.", Rec."No.");
                            //WorkCenterQCChk.SetRange(Type, Rec.Type);
                            If WorkCenterQCChk.FindFirst() then
                                Page.Run(50291, WorkCenterQCChk)
                        end;
                    end;
                end;
            }
        }
    }

    trigger OnClosePage()
    var
        TempProdJnl: Record "Temp Production Journal";
        ItemJournalLine: Record "Item Journal Line";
        SerialNo: Integer;

    begin
        TempProdJnl.Reset();
        TempProdJnl.SetRange("template Name", Rec."Journal Template Name");
        //TempProdJnl.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        TempProdJnl.SetRange("Document No.", Rec."Document No.");
        if TempProdJnl.FindSet() then begin
            REPEAT
                TempProdJnl.DeleteAll();
            until TempProdJnl.next = 0;
        end;

        TempProdJnl.Reset();
        TempProdJnl.SetAscending("Serial No.", true);
        if TempProdJnl.FindLast() then begin
            SerialNo := TempProdJnl."Serial No." + 1;
        end else begin
            SerialNo := 1;
        end;



        Rec.SetRange("Journal Template Name", 'PROD. ORDE');
        Rec.SetRange("Entry Type", Rec."Entry Type"::Output);
        //Rec.SetRange("Line No.", Rec."Line No.");

        //Rec.SetRange("No.", Rec."Work Center No.");
        If Rec.FindSet() then begin
            repeat
                TempProdJnl.Init;
                TempProdJnl."Serial No." := SerialNo;
                TempProdJnl."template Name" := Rec."Journal Template Name";
                TempProdJnl."Document No." := Rec."Document No.";
                TempProdJnl."Line No." := Rec."Line No.";
                TempProdJnl."Work Center No." := Rec."No.";
                TempProdJnl."Actual Quantity" := Rec.Quantity;
                TempProdJnl."Start Time" := Rec."Start Time";
                TempProdJnl."End Time" := Rec."End Time";
                TempProdJnl."Down Time" := Rec."Down Time";
                TempProdJnl."Total Worked Time" := Rec."Total Worked Time";
                TempProdJnl."Total RunTime in minutes" := Rec."Total RunTime in minutes";
                TempProdJnl."Prod QC Check" := Rec."Prod QC Check";
                TempProdJnl."Run Time" := Rec."Run Time";
                TempProdJnl."Setup Time Calculation" := Rec."Setup Time Calculation";
                SerialNo += 1;
                TempProdJnl.Insert;
            until Rec.next() = 0;
        end;
    end;

    trigger OnAfterGetRecord()
    var
        myInt: Integer;
        TempProdJnl: Record "Temp Production Journal";

        app: Codeunit "Approvals Mgmt.";

    begin
    end;

    var
        StartTime: Time;
        EndTime: Time;


        TotalWorkedTime: Duration;
        TotalWorkedMinutes: Decimal;

        BreakDuration: Duration;
        BreakDuration1: Duration;



    local procedure RecalculateWorkedTime()
    var
        WorkDur: Duration;
    begin
        //if (StartTime <> 0T) and (EndTime <> 0T) then begin
        //   WorkDur := EndTime - StartTime;
        if (Rec."Start Time" <> 0T) and (Rec."End Time" <> 0T) then begin
            WorkDur := Rec."End Time" - Rec."Start Time";//ALUV-8-DP-13Jan2026 add setup time field

            // TotalWorkedTime := WorkDur - BreakDuration;
            // TotalWorkedMinutes := TotalWorkedTime / 60000;
            Rec.Validate("Total Worked Time", (WorkDur + BreakDuration + BreakDuration1));//ALUV-7-DP21Jan2026 add break duration1
            Rec.Validate("Total RunTime in minutes", (Rec."Total Worked Time" / 60000));
        end;
    end;

    local procedure ParseBreakTime(Input: Text): Duration
    var
        Parts: List of [Text];
        P: Text;
        Dur: Duration;
        Hours: Decimal;
        Minutes: Decimal;
        Seconds: Decimal;
        ValueTxt: Text;
        ValueDec: Decimal;
        LastChar: Text[1];
    begin
        Dur := 0;
        Input := LowerCase(Input);

        // Handle "1:20:30" or "1:20"
        if StrPos(Input, ':') > 0 then
            exit(ParseColonTime(Input));

        Input := ConvertWords(Input);

        Parts := Input.Split(' ');

        foreach P in Parts do begin
            if P <> '' then begin
                LastChar := CopyStr(P, StrLen(P), 1);
                ValueTxt := CopyStr(P, 1, StrLen(P) - 1);

                if not Evaluate(ValueDec, ValueTxt) then
                    ValueDec := 0;

                case LastChar of
                    'h':
                        Hours += ValueDec;
                    'm':
                        Minutes += ValueDec;
                    's':
                        Seconds += ValueDec;
                end;
            end;
        end;

        Dur := (Hours * 3600000) + (Minutes * 60000) + (Seconds * 1000);
        exit(Dur);
    end;

    local procedure ParseColonTime(Input: Text): Duration
    var
        Parts: List of [Text];
        H: Integer;
        M: Integer;
        S: Integer;
        Tmp: Integer;
    begin
        Parts := Input.Split(':');

        if Parts.Count >= 1 then begin
            if Evaluate(Tmp, Parts.Get(1)) then
                H := Tmp;
        end;

        if Parts.Count >= 2 then begin
            if Evaluate(Tmp, Parts.Get(2)) then
                M := Tmp;
        end;

        if Parts.Count >= 3 then begin
            if Evaluate(Tmp, Parts.Get(3)) then
                S := Tmp;
        end;

        exit((H * 3600000) + (M * 60000) + (S * 1000));
    end;

    local procedure ConvertWords(Txt: Text): Text
    begin
        Txt := ReplaceWord(Txt, 'hours', 'h');
        Txt := ReplaceWord(Txt, 'hour', 'h');
        Txt := ReplaceWord(Txt, 'hr', 'h');

        Txt := ReplaceWord(Txt, 'minutes', 'm');
        Txt := ReplaceWord(Txt, 'minute', 'm');
        Txt := ReplaceWord(Txt, 'min', 'm');

        Txt := ReplaceWord(Txt, 'seconds', 's');
        Txt := ReplaceWord(Txt, 'second', 's');
        Txt := ReplaceWord(Txt, 'sec', 's');

        exit(Txt);
    end;

    local procedure ReplaceWord(Txt: Text; FindTxt: Text; WithTxt: Text): Text
    var
        Pos: Integer;
    begin
        Pos := StrPos(Txt, FindTxt);
        while Pos > 0 do begin
            Txt := CopyStr(Txt, 1, Pos - 1) + WithTxt +
                   CopyStr(Txt, Pos + StrLen(FindTxt));
            Pos := StrPos(Txt, FindTxt);
        end;

        exit(Txt);
    end;



}



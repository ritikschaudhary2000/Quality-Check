pageextension 80286 "Released ProdOrdLines" extends "Released Prod. Order Lines"
{
    layout
    {
    }

    actions
    {
        addafter(ProductionJournal)
        {
            action("Production Quality Check")
            {
                ApplicationArea = All;
                Image = Process;
                Caption = 'Production Quality Check';
                Visible = CheckForMM OR CheckForDP;
                // Visible = false;

                trigger OnAction();
                var
                    QCCheckData: Record "Prod QC Check ";
                    QCNo: Integer;
                    QCChk: Record "Prod QC Check ";
                begin

                    // If (CheckForDP = true OR CheckForMM = true) then begin

                    QCChk.Reset();
                    IF QCChk.FindLast() then begin
                        QCNo := QCChk."QC No." + 1;
                    end;

                    //ALUV-8 : Modermix    ALUV-8-AD-26April2026 Start
                    /* QCChk.Reset;
                     QCChk.SetRange("Document No", Rec."Prod. Order No.");
                     QCChk.SetRange("Item No.", Rec."Item No.");
                     If Not QCChk.FindFirst() then begin
                     */
                    //ALUV-8 : Modermix    ALUV-8-AD-26April2026 End



                    If Rec."Finished Quantity" <> 0 then begin
                        IF Rec.Status = rec.Status::Released then begin
                            ItemLedEntry.Reset;
                            ItemLedEntry.SetRange(ItemLedEntry."Document No.", Rec."Prod. Order No.");
                            ItemLedEntry.SetRange(ItemLedEntry."Item No.", Rec."Item No.");
                            ItemLedEntry.Setfilter("Entry Type", '%1', ItemLedEntry."Entry Type"::Output);
                            //ALUV-8 : Modermix    ALUV-8-AD-26April2026 start
                            ItemLedEntry.SetFilter("QC Cecked", '=%1', false);
                            ItemLedEntry.SetFilter("QC No.", '<0');
                            //ALUV-8 : Modermix    ALUV-8-AD-26April2026 End

                            If ItemLedEntry.FindSet() then
                                repeat
                                    QCChk.Init;
                                    QCChk."QC No." := QcNo;
                                    QCChk."Line No." := ItemLedEntry."Entry No.";
                                    QCChk."Posting Date" := ItemLedEntry."Posting Date";
                                    QCChk.Time := Time;
                                    QCChk.Validate("ENtry Type", QCChk."ENtry Type"::Transfer);
                                    QCChk."Document type" := ItemLedEntry."Document Type";
                                    QCChk."Document No" := Rec."Prod. Order No.";
                                    QCChk."Purchase Document No." := ItemLedEntry."Document No.";
                                    QCChk."Item No." := ItemLedEntry."Item No.";
                                    QCChk.Location := ItemLedEntry."Location Code";
                                    QCChk.Validate(Quantity, ItemLedEntry.Quantity);
                                    //ItemLedEntry.CalcFields("Cost Amount (Actual)");
                                    //QCChk."Cost Amount Actual" := ItemLedEntry."Cost Amount (Actual)";
                                    QCChk."Order Type" := ItemLedEntry."Order Type";

                                    Commit();
                                    QCChk.Insert();
                                    QcNo := QcNo + 1;
                                until ItemLedEntry.next = 0;

                        end;
                    end;
                    // end;

                    IF Rec."Finished Quantity" > 0 then begin
                        QCCheckData.Reset;
                        QCCheckData.SetRange("Document No", Rec."Prod. Order No.");
                        QCCheckData.SetRange("Item No.", Rec."Item No.");
                        If QCCheckData.FindFirst() then
                            Page.Run(50284, QCCheckData);
                    end else
                        Error('No value found in Finished orders qty.');
                end;

                //  end;

            }


        }

    }

    trigger OnAfterGetCurrRecord()
    var

    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;

    trigger OnOpenPage()
    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);

        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";


        CheckForEP := RecComInfo."Enable for Company EP";


        CheckForDP := RecComInfo."Enable for Company DPILLC";



    end;


    var
        ProdOrd: Record "Production Order";
        ProdOrderLine: Record "Prod. Order Line";
        ItemLedEntry: Record "Item Ledger Entry";
        QCChk: Record "Prod QC Check ";
        QcNo: Integer;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;

}
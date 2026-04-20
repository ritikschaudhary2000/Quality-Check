page 50284 Production_QualityCheck
{

    Caption = 'Production_QualityCheck';
    PageType = List;
    SourceTable = "Prod QC Check ";
    UsageCategory = Lists;
    ApplicationArea = All;



    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("QC No."; Rec."QC No.")
                {
                    ToolTip = 'Specifies the value of the QC No. field.', Comment = '%';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Time"; Rec."Time")
                {
                    ToolTip = 'Specifies the value of the Time field.', Comment = '%';
                }
                field("Entry Type"; Rec."ENtry Type")
                {
                    ToolTip = 'Specifies the value of the ENtry Type field.', Comment = '%';
                }

                field("Document No"; Rec."Document No")
                {
                    ToolTip = 'Specifies the value of the Document No field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                }
                field("Cost Amount Actual"; Rec."Cost Amount Actual")
                {
                    ToolTip = 'Specifies the value of the Cost Amount Actual field.', Comment = '%';
                }
                field("Order Type"; Rec."Order Type")
                {
                    ToolTip = 'Specifies the value of the Order Type field.', Comment = '%';
                }


                field("Purchase Document No."; Rec."Purchase Document No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Document No. field.', Comment = '%';
                }
                field("Packing condition"; Rec."Packing condition")
                {
                    ToolTip = 'Specifies the value of the Packing condition field.', Comment = '%';
                }

                field("QC Check"; Rec."QC Check")
                {
                    ToolTip = 'Specifies the value of the QC Check field.', Comment = '%';
                }
                field("QC Status"; Rec."QC Status")
                {
                    ToolTip = 'Specifies the value of the QC Status field.', Comment = '%';
                }
                field("QC Reason Code"; Rec."QC Reason Code")
                {
                    ToolTip = 'Specifies the value of the QC Reason Code field.', Comment = '%';
                    Visible = CheckForMM;
                }
                field("QC Reason Codes"; Rec."QC Reason Codes")
                {
                    ToolTip = 'Specifies the value of the QC Reason Code field.', Comment = '%';
                    Visible = CheckForDP;
                }
                field("QC Category"; Rec."QC Category")
                {
                    Visible = CheckForMM;
                }
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
                field("Discard Location"; Rec."Discard Location")
                {
                    ToolTip = 'Specifies the value of the Discard Location field.', Comment = '%';
                }
                field(Slump; Rec.Slump)
                {

                }
                field(Temperature; Rec.Temperature)
                {

                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(38), "No." = field("Document No");
                // SubPageLink = "Table ID" = CONST(38), "No." = FIELD("QC No"), "Document Type" = field("Document Type");
            }
        }
    }


    actions
    {
        area(Processing)
        {
            action("Post Quality Check")
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ItemJnl: Record "Item Journal Line";
                    page: page 393;
                    LineNo: Integer;
                    ItemJnlPost: Codeunit "Item Jnl.-Post";
                begin
                    ItemJnl.Reset();
                    IF ItemJnl.FindLast() then begin
                        LineNo := LineNo + 1000;
                    end;
                    If Rec.FindSet() then begin
                        repeat
                            IF (Rec."QC Status" = Rec."QC Status"::Fail) then begin
                                repeat
                                    ItemJnl.Init();
                                    ItemJnl.Validate("Journal Template Name", 'TRANSFER');
                                    ItemJnl.Validate("Journal Batch Name", 'DEFAULT');
                                    ItemJnl."Posting Date" := Rec."Posting Date";
                                    ItemJnl."Document No." := Rec."Document No";
                                    ItemJnl."Line No." := LineNo;
                                    ItemJnl.Validate("Item No.", Rec."Item No.");
                                    ItemJnl.Validate(Quantity, Rec.Quantity);
                                    ItemJnl."Entry Type" := ItemJnl."Entry Type"::Transfer;
                                    ItemJnl."Location Code" := Rec."Location Code";
                                    ItemJnl."New Location Code" := 'QC FAILED';
                                    ItemJnl.Insert();
                                    LineNo := LineNo + 1000;
                                until Rec.Next() = 0;
                                //  end else
                            end;
                            /*
                              IF (Rec."QC Status" = Rec."QC Status"::Pass) then begin
                                  repeat
                                      ItemJnl.Init();
                                      ItemJnl.Validate("Journal Template Name", 'TRANSFER');
                                      ItemJnl.Validate("Journal Batch Name", 'DEFAULT');
                                      ItemJnl."Posting Date" := Rec."Posting Date";
                                      ItemJnl."Document No." := Rec."Document No";
                                      ItemJnl."Line No." := LineNo;
                                      ItemJnl.VALIDATE("Item No.", Rec."Item No.");
                                      ItemJnl.VALIDATE(Quantity, Rec.Quantity);
                                      ItemJnl."Entry Type" := ItemJnl."Entry Type"::Transfer;
                                      ItemJnl.VALIDATE("Location Code", Rec."Location Code");
                                      ItemJnl.VALIDATE("New Location Code", 'MAIN');
                                      ItemJnl.Insert();
                                      LineNo := LineNo + 1000;

                                  until Rec.Next() = 0;


                              end;
                              */



                            //CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post");
                            //ItemJnlPost.Run(ItemJnl);
                            QCChk.Reset();
                            QCChk.SetRange("QC No.", Rec."QC No."); //ALUV-8 : Modermix    ALUV-8-AD-26April2026 ..Filtering the records based on QC No. to avoid picking up the same record again for posting when user clicks on post button multiple times.

                            If QCChk.FindFirst() then begin
                                repeat
                                    if not PostedQCChk.Get(QCChk."QC No.", QCChk."Line No.") then begin //ALUV-8 : Modermix    ALUV-8-AD-26April2026..Checking if the record is already posted to avoid duplicate records in posted table when user clicks on post button mu
                                        PostedQCChk.Init;
                                        PostedQCChk."QC No." := QCChk."QC No.";
                                        PostedQCChk."Line No." := QCChk."Line No.";
                                        PostedQCChk."Posting Date" := QCChk."Posting Date";
                                        PostedQCChk.Time := Time;
                                        PostedQCChk.Validate("ENtry Type", PostedQCChk."ENtry Type"::Transfer);
                                        PostedQCChk."Document type" := QCChk."Document Type";
                                        PostedQCChk."Document No" := QCChk."Purchase Document No.";

                                        PostedQCChk."Item No." := QCChk."Item No.";
                                        PostedQCChk.Location := QCChk."Location Code";
                                        PostedQCChk.Quantity := QCChk.Quantity;
                                        //ItemLedEntry.CalcFields("Cost Amount (Actual)");
                                        //PostedQCChk."Cost Amount Actual" := ItemLedEntry."Cost Amount (Actual)";
                                        PostedQCChk."Order Type" := QCChk."Order Type";
                                        PostedQCChk."QC Status" := QCChk."QC No.";
                                        PostedQCChk."QC Check" := QCChk."QC Check";
                                        PostedQCChk."QC Reason Code" := QCChk."QC Reason Code";

                                        Commit();
                                        PostedQCChk.Insert();
                                    end;
                                until QCChk.Next() = 0;
                            end;
                        until Rec.Next() = 0;
                    end;


                    //PostedQCChk.TransferFields(QCChk);
                    // PostedQCChk.Insert();

                    // If QCChk."QC Check" = true then
                    //   If ((QCChk."QC Status" = QCChk."QC Status"::Pass) And (QCChk."QC Status" = QCChk."QC Status"::Fail)) then
                    //     If QCChk.FindSet() then
                    //       QCChk.DeleteAll();

                end;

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
        // CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;

    trigger OnOpenPage()
    begin

        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        // CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;


    var
        ProdOrd: Record "Production Order";
        ProdOrderLine: Record "Prod. Order Line";
        ItemLedEntry: Record "Item Ledger Entry";
        QCChk: Record "Prod QC Check ";
        ReleasedProdOrderLines: Record "Prod. Order Line";
        PostedQCChk: Record "Prod QC Check Posted Detail";
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;
        pa: Page 5510;




}

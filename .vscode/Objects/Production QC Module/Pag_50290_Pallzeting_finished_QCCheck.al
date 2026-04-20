page 50290 "Pallzeting_finished_QCCheck"
{
    ApplicationArea = All;
    Caption = 'Pallzeting_finished_QCCheck';
    PageType = List;
    SourceTable = "WorkCenter_QCCheck";
    UsageCategory = Lists;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the value of the Entry Type field.', Comment = '%';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field("Document No"; Rec."Document No")
                {
                    ToolTip = 'Specifies the value of the Document No field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field("No."; Rec."No.")
                {

                }
                field("Work Center No."; Rec."Work Center No.")
                {

                }
                field("Work center Description"; Rec."Work center Description")
                {

                }
                field("Packing condition"; Rec."Packing condition")
                {
                    ToolTip = 'Specifies the value of the Packing condition field.', Comment = '%';
                }
                field(Labeling; Rec.Labeling)
                {
                    ToolTip = 'Specifies the value of the Labeling field.', Comment = '%';
                }
                field("Visual appearance"; Rec."Visual appearance")
                {
                    ToolTip = 'Specifies the value of the Visual appearance field.', Comment = '%';
                }
                field("Physical count / Weighment"; Rec."Physical count / Weighment")
                {
                    ToolTip = 'Specifies the value of the Physical count / Weighment field.', Comment = '%';
                }
                field("Handling condition"; Rec."Handling condition")
                {
                    ToolTip = 'Specifies the value of the Handling condition field.', Comment = '%';
                }
                field("Box formation"; Rec."Box formation")
                {

                }
                field(Bundling; Rec.Bundling)
                {

                }
                field(Finishing; Rec.Finishing)
                {

                }
                field(Remarks; Rec.Remarks)
                {

                }
                field(Slump; Rec.Slump)
                {

                }
                field(Temperature; Rec.Temperature)
                {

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
                }
                field("QC Done"; Rec."QC Done")
                {
                    Editable = false;
                }




            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::WorkCenter_QCCheck),
                "No." = field(Keyfactbox);
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Pallzeting_finished_QCPost)
            {
                ApplicationArea = All;
                Caption = 'Post_WorkCenter_QC';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Post;

                trigger OnAction()
                var
                    PostedQCChk: Record WorkCenter_Posted_QCCheck;
                    QCNo: Integer;
                    Prodjnl: Record "Item Journal Line";
                begin

                    QCNo := QCNo + 1;

                    PostedQCChk.Reset();
                    IF PostedQCChk.FindLast() then begin
                        QCNo := PostedQCChk."QC No" + 1;
                    end;

                    Rec.TestField("QC Check");
                    Rec.TestField("QC Status");
                    If (Rec."QC Check" = true) And (Rec."QC Status" = Rec."QC Status"::Pass) then begin
                        PostedQCChk.Reset;
                        PostedQCChk.setrange("Document No", Rec."Document No");
                        PostedQCChk.SetRange("Work Center No.", Rec."Work Center No.");
                        PostedQCChk.SetRange("Line No.", Rec."Line No.");
                        //PostedQCChk.SetRange(Type, Rec.Type);
                        If Not PostedQCChk.FindFirst() then begin
                            repeat
                                PostedQCChk.Init();
                                PostedQCChk."QC No" := QCNo;
                                PostedQCChk."Line No." := Rec."Line No.";
                                PostedQCChk."Document No" := Rec."Document No";
                                PostedQCChk."Document Type" := Rec."Document Type";
                                PostedQCChk."Entry Type" := Rec."Entry Type";
                                PostedQCChk."Item No." := Rec."Item No.";
                                PostedQCChk."Output Quantity" := Rec."Output Quantity";
                                PostedQCChk."Posting Date" := Rec."Posting Date";
                                PostedQCChk.Type := Rec.Type;
                                PostedQCChk."Work Center No." := Rec."Work Center No.";
                                PostedQCChk."Work center Description" := Rec."Work center Description";
                                PostedQCChk."QC Done" := true;
                                PostedQCChk."QC Status" := Rec."QC Status";
                                PostedQCChk."QC Check" := Rec."QC Check";
                                PostedQCChk."QC Reason Code" := Rec."QC Reason Code";
                                PostedQCChk."Handling condition" := Rec."Handling condition";
                                PostedQCChk.Labeling := Rec.Labeling;
                                PostedQCChk."Packing condition" := Rec."Packing condition";
                                PostedQCChk."Physical count / Weighment" := Rec."Physical count / Weighment";
                                PostedQCChk."Visual appearance" := Rec."Visual appearance";
                                PostedQCChk."Box formation" := Rec."Box formation";
                                PostedQCChk.Bundling := Rec.Bundling;
                                PostedQCChk.Finishing := Rec.Finishing;
                                PostedQCChk.Remarks := Rec.Remarks;
                                Commit();
                                PostedQCChk.Insert();
                                QCNo := QCNo + 1;

                                Rec."QC Done" := true;
                                Rec.Modify();

                                Prodjnl.reset;
                                Prodjnl.SetRange("Journal Template Name", 'PROD. ORDE');
                                Prodjnl.setrange("Document No.", Rec."Document No");
                                Prodjnl.SetRange("Line No.", Rec."Line No.");
                                Prodjnl.SetRange("No.", Rec."Work Center No.");
                                If Prodjnl.FindFirst() then begin
                                    Prodjnl."Prod QC Check" := true;
                                    Prodjnl.Modify();
                                end;

                            until PostedQCChk.next = 0;
                            Message('QC check is done for this machine', '%1', Rec."Work Center No.");
                        end else
                            Message('QC already done for machine', '%1', Rec."Work Center No.");
                    end;
                end;

            }
        }
    }
    trigger OnAfterGetRecord()

    var
        myInt: Integer;
    begin
        If Rec."QC No" <> 0 then begin
            Rec.Keyfactbox := Format(Rec."QC No");
            Rec.Modify();
        end;

    end;

}

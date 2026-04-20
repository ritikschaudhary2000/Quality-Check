page 50289 Posted_WorkcenterQCCheck
{
    ApplicationArea = All;
    Caption = 'All Machines_Posted QCCheck';
    PageType = List;
    SourceTable = WorkCenter_Posted_QCCheck;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("QC No"; Rec."QC No")
                {
                    ToolTip = 'Specifies the value of the QC No field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Time"; Rec."Time")
                {
                    ToolTip = 'Specifies the value of the Time field.', Comment = '%';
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
                field("Output Quantity"; Rec."Output Quantity")
                {
                    ToolTip = 'Specifies the value of the Output Quantity field.', Comment = '%';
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

                }
                field(Slump; Rec.Slump)
                {

                }
                field(Temperature; Rec.Temperature)
                {

                }
            }
        }
    }
}

page 80401 Posted_Production_QualityCheck
{
    ApplicationArea = All;
    Caption = 'Posted_Production_QualityCheck';
    PageType = List;
    SourceTable = "Prod QC Check Posted Detail";
    UsageCategory = Lists;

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
                field("ENtry Type"; Rec."ENtry Type")
                {
                    ToolTip = 'Specifies the value of the ENtry Type field.', Comment = '%';
                }
                field("Document type"; Rec."Document type")
                {
                    ToolTip = 'Specifies the value of the Document type field.', Comment = '%';
                    Visible = false;
                }
                field("Document No"; Rec."Document No")
                {
                    ToolTip = 'Specifies the value of the Document No field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.', Comment = '%';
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
                field("Issue Date"; Rec."Issue Date")
                {
                    ToolTip = 'Specifies the value of the Issue Date field.', Comment = '%';
                    Visible = false;
                }
                field("Review Date"; Rec."Review Date")
                {
                    ToolTip = 'Specifies the value of the Review Date field.', Comment = '%';
                    Visible = false;
                }
                field("vendor Invoice No."; Rec."vendor Invoice No.")
                {
                    ToolTip = 'Specifies the value of the vendor Invoice No. field.', Comment = '%';
                    Visible = false;
                }
                field("Purchase Document No."; Rec."Purchase Document No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Document No. field.', Comment = '%';
                    Visible = false;
                }
                field("Packing condition"; Rec."Packing condition")
                {
                    ToolTip = 'Specifies the value of the Packing condition field.', Comment = '%';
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
                field(Location; Rec.Location)
                {
                    ToolTip = 'Specifies the value of the Location field.', Comment = '%';
                }
            }
        }
    }
}

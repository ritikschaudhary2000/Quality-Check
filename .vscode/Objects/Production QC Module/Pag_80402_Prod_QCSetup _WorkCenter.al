page 80402 Prod_QC_Setup
{
    ApplicationArea = Basic, Suite;

    Caption = 'Prod_QC_Setup';
    PageType = List;
    SourceTable = "Prod QC WorkCenter Setup";
    UsageCategory = Administration;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Machine Center No"; Rec."Machine Center No")
                {
                    ApplicationArea = Basic, Suite;


                }
                field("QC WorkCenter Check Process"; Rec."QC WorkCenter Check Process")
                {
                    ApplicationArea = Basic, Suite;


                }
            }
        }
    }
    var
        SL: Record 324;
        sp: page 471;

}

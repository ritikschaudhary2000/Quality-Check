page 50299 QC_PlantMach_WorkCenter_Setup
{
    ApplicationArea = Basic, Suite;

    Caption = 'QC Plant Work Center Setup';
    PageType = Card;
    SourceTable = "QC PlantMach WorkCenter Setup";
    UsageCategory = Administration;
    Editable = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("QC WorkCenter Plant Machine 1"; Rec."QC WorkCenter Plant Machine 1")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("QC WorkCenter Plant Machine 2"; Rec."QC WorkCenter Plant Machine 2")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("QC WorkCenter Plant Machine 3"; Rec."QC WorkCenter Plant Machine 3")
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

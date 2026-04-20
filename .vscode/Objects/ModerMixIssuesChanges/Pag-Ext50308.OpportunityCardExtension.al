/*
pageextension 50308 OpprtunityCardExt extends "Opportunity Card"
{
    layout
    {
        addafter(Status)
        {
            field("Dry Mix Item"; Rec."Dry Mix Item")
            {
                ApplicationArea = All;
                Visible = CheckForMM;
            }
            field("Cash Customer"; Rec."Cash Customer")
            {
                ApplicationArea = All;
                Visible = CheckForMM;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
    begin
        Clear(CheckForMM);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
    end;

    trigger OnOpenPage()
    begin
        Clear(CheckForMM);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
    end;

    var
        Cust: Record Customer;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;

}
 */
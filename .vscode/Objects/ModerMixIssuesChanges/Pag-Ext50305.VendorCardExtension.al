pageextension 50305 VendorcardExt extends "Vendor Card"
{
    layout
    {
        addafter("Balance Due (LCY)")
        {
            field("Credit Limit(LCY)"; Rec."Credit Limit(LCY)")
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
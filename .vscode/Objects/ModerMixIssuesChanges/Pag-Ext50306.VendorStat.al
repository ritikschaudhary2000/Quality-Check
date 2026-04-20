pageextension 50306 VendorStatExt extends "Vendor Statistics"
{
    layout
    {


        modify("Amt. Rcd. Not Invoiced (LCY)")
        {
            Caption = 'GRN done pending for invoice';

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

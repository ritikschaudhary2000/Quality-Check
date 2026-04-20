pageextension 50292 CustomercardExt extends "Customer Card"
{
    layout
    {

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

    trigger OnClosePage()
    begin
        Rec.TestField("Trade Licence No.");
        //Rec.TestField(vat);
    end;

    var
        Cust: Record Customer;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;

}
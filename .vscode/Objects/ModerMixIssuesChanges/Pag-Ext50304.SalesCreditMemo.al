pageextension 50304 SalesCreditNoteExt extends "Sales Credit Memo"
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

        //NTZDP17DEC25
        If CheckForMM = true then
            CurrPage.Caption := 'Sales Credit Note';
    end;

    var
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
}

pageextension 50301 SalesQuotesubformExt extends "Sales Quote Subform"
{
    layout
    {
        modify("Unit Price")
        {
            trigger OnAfterValidate()
            begin
                If CheckForMM = true then begin
                    IF Item.get(Rec."No.") then begin
                        If (Rec."Unit Price" < item."Unit Price") then
                            Error('Unit Price cannot be less than Item master unit price');
                    end;
                end;
            end;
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
        Item: Record Item;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
}

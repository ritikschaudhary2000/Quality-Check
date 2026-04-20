pageextension 50300 SalesOrderExt extends "Sales Order"
{
    layout
    {
        addafter(Status)
        {
            field("Receiptno for Adv Received"; Rec."Receiptno for Adv Received")
            {
                ApplicationArea = All;
                Visible = CheckForMM;
            }
            /* 
            field("Dry Mix Item"; Rec."Dry Mix Item")
            {
                ApplicationArea = All;
                Visible = CheckForMM;
                trigger OnValidate()
                begin
                    salessetup.Get();
                    If Rec."Dry Mix Item" = true then begin
                        Rec."Additional Requirement" := salessetup."Additional Requirem DryMixItem";
                        Rec.Notes := salessetup."Notes for DryMix Item";
                        Rec."Terms & Conditions" := salessetup."Terms & Condition DryMixItem";
                        Rec."Cash Customer" := false;
                        Rec.Modify();
                    end;
                end;
            }
            field("Cash Customer"; Rec."Cash Customer")
            {
                ApplicationArea = All;
                Visible = CheckForMM;
                trigger OnValidate()
                begin
                    If Rec."Cash Customer" = true then begin
                        salessetup.Get();
                        Rec."Additional Requirement" := salessetup."Additional Requir CashCustomer";
                        Rec.Notes := salessetup."Notes for Cash Customer";
                        Rec."Terms & Conditions" := salessetup."Terms & Condition CashCustomer";
                        Rec."Dry Mix Item" := false;
                        Rec.Modify();
                    end;
                end;
            }
            */
        }
        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            begin
                If CheckForMM = true then begin
                    Cust.Reset;
                    Cust.SetRange("No.", Rec."Sell-to Customer No.");
                    Cust.SetFilter("Trade Licence No.", '=%1', '');
                    If Cust.FindFirst() then
                        Error('This customer do not have Trade License No. Please update Trading License.');
                end;
            end;
        }

        modify("Sell-to Customer Name")
        {
            trigger OnAfterValidate()
            begin
                If CheckForMM = true then begin
                    Cust.Reset;
                    Cust.SetRange("No.", Rec."Sell-to Customer No.");
                    Cust.SetFilter("Trade Licence No.", '=%1', '');
                    If Cust.FindFirst() then
                        Error('This customer do not have Trade License No. Please update Trading License.');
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
        Cust: Record Customer;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        SO: page "Sales Order";
        salessetup: Record "Sales & Receivables Setup";
        sqpage: Page "Sales Quote";
}

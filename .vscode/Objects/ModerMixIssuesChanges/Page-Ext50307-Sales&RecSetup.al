/*
pageextension 50307 "Sales&ReceivSetupPageExt" extends "Sales & Receivables Setup"
{
    layout
    {
        // Add changes to page layout here
        addafter(Archiving)
        {
            group("Terms & Conditions Group DryMixItem")
            {
                Caption = 'Terms & Conditions for DryMix Item';
                Visible = VisCompMM;
                field("Terms & Condition DryMixItem"; Rec."Terms & Condition DryMixItem")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }
            }
            group("Notes Group DryMixItem")
            {
                Caption = 'Notes for DryMixItem';
                Visible = VisCompMM;
                field("Notes for DryMix Item"; Rec."Notes for DryMix Item")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }
            }
            group("Additional DryMixItem")
            {
                Caption = 'Additional Requirement for DryMixItem';
                field("Additional Requirem DryMixItem"; Rec."Additional Requirem DryMixItem")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }

            }
            group("Terms & Conditions Group Cash Customer")
            {
                Caption = 'Terms & Conditions for Cash Customer';
                Visible = VisCompMM;
                field("Terms & Condition CashCustomer"; Rec."Terms & Condition CashCustomer")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }

            }
            group("Notes Group  Cash Customer")
            {
                Caption = 'Notes for  Cash Customer';
                Visible = VisCompMM;
                field("Notes for Cash Customer"; Rec."Notes for Cash Customer")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }


            }
            group("Additional Requirement for Cash Customer")
            {
                Caption = 'Additional Requirement for Cash Customer';
                field("Additional Requir CashCustomer"; Rec."Additional Requir CashCustomer")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    MultiLine = true;
                }

            }

        }

    }
    //ALUV-8-RC-01Dec2025 End 
    trigger OnOpenPage()
    begin
        Clear(VisCompMM);
        if CompInfoRec.get() then;
        VisCompMM := CompInfoRec."Enable for Company MM";
    end;

    trigger OnAfterGetRecord()
    begin
        if CompInfoRec.get() then;
        VisCompMM := CompInfoRec."Enable for Company MM";
    end;



    var
        VisCompMM: Boolean;
        CompInfoRec: Record "Company Information";
}
*/
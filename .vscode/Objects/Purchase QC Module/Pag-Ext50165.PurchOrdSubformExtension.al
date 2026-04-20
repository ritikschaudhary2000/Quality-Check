pageextension 80277 PurchaseLineExtension extends "Purchase Order Subform"
{

    layout
    {
        addbefore("Planned Receipt Date")
        {
            field("QC Check"; Rec."QC Check")
            {
                ApplicationArea = All;
            }
            field("QC Reject"; Rec."QC Reject")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        addafter(OrderTracking)
        {
            action(PurchaseRecepit_Quality_Check)

            {
                ApplicationArea = All;
                RunObject = Page "QC Check";
                //RunPageLink = "Internal LPO No." = field("No.");
                RunPageLink = "Purchase Document No." = field("No.");
                Visible = false;
                trigger OnAction()

                var
                    QCCheck: Record "QC Check ";
                    QCCheckPage: Page "QC Check";
                    PurchLine: Record "Purchase Line";
                begin
                    QCCheck.reset;
                    //  QCCheck.SetRange("Internal LPO No.", Rec."No.");
                    QCCheck.SetRange("Purchase Document No.", Rec."No.");
                    If QCCheck.FindSet() then begin
                        PurchLine.Reset();
                        PurchLine.SetRange(Type, Rec."Document Type");
                        PurchLine.SetRange("Document No.", Rec."No.");
                        IF PurchLine.FindSet() then
                            // IF PurchLine."Quantity Received" <> 0 then begin
                            IF PurchLine.Quantity <> 0 then begin
                                // PAGE.RunModal(PAGE::"QC Check", Rec, Rec."No.")                       
                                Page.Run(50160, QCCheck);
                                //QCCheckPage.RunModal() = Action::OK;
                            end;
                    end;
                end;


            }
        }


    }
}
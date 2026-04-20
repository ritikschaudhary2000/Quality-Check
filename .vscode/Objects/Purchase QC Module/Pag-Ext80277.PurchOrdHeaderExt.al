pageextension 50165 PurchaseHeadExtension extends "Purchase Order"
{
    actions
    {

        addafter("Archive Document")
        {
            action(Purchase_Quality_Check)
            {
                ApplicationArea = All;
                RunObject = Page "QC Check";
                Promoted = true;
                PromotedCategory = Process;
                RunPageLink = "Purchase Document No." = field("No.");

                trigger OnAction()
                var
                    QCCheck: Record "QC Check ";
                    QCCheckPage: Page "QC Check";
                    PostPurchRecep: Record "Purch. Rcpt. Header";
                    PurchLine: Record "Purchase Line";
                    p: page 50;
                begin

                    QCCheck.reset;
                    QCCheck.SetRange("Purchase Document No.", Rec."No.");
                    If QCCheck.FindSet() then begin
                        PurchLine.Reset();
                        PurchLine.SetRange(Type, Rec."Document Type");
                        PurchLine.SetRange("Document No.", Rec."No.");
                        IF PurchLine.FindSet() then
                            IF PurchLine."Quantity Received" <> 0 then begin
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

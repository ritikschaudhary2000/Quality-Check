pageextension 80278 "Post_Purch_Receipt" extends "Posted Purchase Receipt"
{

    actions
    {
        addafter("Co&mments")
        {
            action(PostedPurchase_QualityCheck)
            {
                ApplicationArea = Suite;
                trigger OnAction()
                var
                    QCCheck: Record "QC Check ";
                    QCCheckPage: Page "QC Check";
                    PostPurchRecep: Record "Purch. Rcpt. Header";
                    PurchLine: Record "Purchase Line";
                begin
                    QCCheck.reset;
                    QCCheck.SetRange("Posted receipt No.", Rec."No.");
                    If QCCheck.FindSet() then begin                       
                            Page.Run(50160, QCCheck);
                    end;

                end;
            }
        }
    }


}

/*
pageextension 50309 SalesQuotext extends "Sales Quote"
{
   layout
   {
       addafter(Status)
       {

           field("Dry Mix Item"; Rec."Dry Mix Item")
           {
               ApplicationArea = All;
               Visible = CheckForMM;

               trigger OnValidate()
               begin
                   If Rec."Dry Mix Item" = true then begin
                       salessetup.Get();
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
       salessetup: Record "Sales & Receivables Setup";
}
*/
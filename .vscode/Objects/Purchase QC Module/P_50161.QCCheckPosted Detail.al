page 50161 "QC Check Posted Detail"
{
    ApplicationArea = All;
    Caption = 'QC Check Posted Detail';
    PageType = List;
    SourceTable = 50161;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Quality No."; Rec."Quality No.")
                {
                    ApplicationArea = All;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field("Document Number"; Rec."Document Number")
                {
                    ApplicationArea = All;
                }
                field("Material Source"; Rec."Material Source")
                {
                    ApplicationArea = All;
                }
                field("Supplier Name"; Rec."Supplier Name")
                {
                    ApplicationArea = All;
                }
                field("Vechile Number"; Rec."Vechile Number")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field("Grading Size"; Rec."Grading Size")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field("Free From Clay Lumps"; Rec."Free From Clay Lumps")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field(Color; Rec.Color)
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field(Signature; Rec.Signature)
                {
                    ApplicationArea = All;
                }
                field("Issue Date"; Rec."Issue Date")
                {

                }
                field("Review Date"; Rec."Review Date")
                {
                    ApplicationArea = All;
                }
                field("vendor Invoice No."; Rec."vendor Invoice No.")
                {
                    ApplicationArea = All;
                }
                field("Posted Receipt  No"; Rec."Posted Receipt  No")
                {
                    ApplicationArea = All;
                    Visible = false;

                }
                field("Packing condition"; Rec."Packing condition")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field(Labeling; Rec.Labeling)
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Visual appearance"; Rec."Visual appearance")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Physical count / Weighment"; Rec."Physical count / Weighment")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Handling condition"; Rec."Handling condition")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }

            }


        }



    }
    trigger OnAfterGetCurrRecord()
    var

    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;

    trigger OnOpenPage()
    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);

        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";


        CheckForEP := RecComInfo."Enable for Company EP";


        CheckForDP := RecComInfo."Enable for Company DPILLC";



    end;

    var
        QCchk: Page 50;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;

}

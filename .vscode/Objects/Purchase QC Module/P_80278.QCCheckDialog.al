page 80278 "QC Check Dialog"
{

    Caption = 'QC Check Dialog';
    PageType = StandardDialog;
    SourceTable = 50160;
    UsageCategory = Lists;
    Editable = false;
    ApplicationArea = Basic;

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
                    Caption = 'Line No';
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
                    Visible = false;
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
                    Visible = false;
                }
                field("Issue Date"; Rec."Issue Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Review Date"; Rec."Review Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("vendor Invoice No."; Rec."vendor Invoice No.")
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
                field("QC Check"; Rec."QC Check")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("QC Status"; Rec."QC Status")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("Discard Location"; Rec."Discard Location")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("Purchase Document No."; Rec."Purchase Document No.")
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

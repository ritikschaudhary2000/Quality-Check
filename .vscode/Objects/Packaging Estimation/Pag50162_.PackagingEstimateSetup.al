/*
page 50162 "Packaging Estimate Setup"
{
    ApplicationArea = All;
    Caption = 'Packaging Estimate Setup';
    PageType = Card;
    SourceTable = "Packaging Estimation Setup";
    UsageCategory = Administration;
    Editable = true;


    layout
    {
        area(Content)
        {
            group("Packaging Setup")
            {
                Caption = 'General';
                field("Ply Type"; Rec."Ply Type")
                {
                    ApplicationArea = All;
                }
                field("Wastage Percentage"; Rec."Wastage Percentage")
                {
                    Visible = CheckForDP;
                    ApplicationArea = All;
                }
                field("Flute Type B"; Rec."Flute Type B")
                {
                    Visible = CheckForDP;
                    ApplicationArea = All;
                }
                field("Flute Type C"; Rec."Flute Type C")
                {
                    Visible = CheckForDP;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Rec."Flute Type B+C Formula" := Rec."Flute Type B" + Rec."Flute Type C";
                        Rec.Modify();
                    end;

                }
                field("Flute Type E"; Rec."Flute Type E")
                {
                    Visible = CheckForDP;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Rec."Flute Type E+C Formula" := Rec."Flute Type E" + Rec."Flute Type C";
                        Rec.Modify();
                    end;

                }
                field("Flute Type B+C Formula"; Rec."Flute Type B+C Formula")
                {

                    Visible = CheckForDP;
                    ApplicationArea = All;
                }
                field("Flute Type E+C Formula"; Rec."Flute Type E+C Formula")
                {
                    Visible = CheckForDP;
                    ApplicationArea = All;
                }

            }
        }
    }
    trigger OnAfterGetCurrRecord()
    var

    begin

        Clear(CheckForDP);

        if RecComInfo.Get() then;
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;

    trigger OnOpenPage()
    begin

        Clear(CheckForDP);
        if RecComInfo.Get() then;
        CheckForDP := RecComInfo."Enable for Company DPILLC";

    end;

    var

        RecComInfo: Record "Company Information";
        CheckForDP: Boolean;

}
*/
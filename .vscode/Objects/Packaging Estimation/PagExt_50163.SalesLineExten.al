/*
pageextension 50163 SalesLineExten extends "Sales Quote Subform"
{

    layout
    {
        modify("Reel Size")
        {
            Visible = false;
        }
        modify("Sheet Size")
        {
            Visible = false;
        }

        addbefore(Quantity)
        {
            field("Ply Type"; Rec."Ply Type")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Carton Type"; Rec."Carton Type")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Length mm"; Rec."Length mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Width mm"; Rec."Width mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Height mm"; Rec."Height mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Reel Size mm"; Rec."Reel Size mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field(Flute; Rec.Flute)
            {
                Visible = CheckForDP;
                ApplicationArea = All;

            }

            field("Layer 1"; Rec."Layer 1")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 2"; Rec."Layer 2")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 3"; Rec."Layer 3")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 4"; Rec."Layer 4")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 5"; Rec."Layer 5")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 6"; Rec."Layer 6")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field("Layer 7"; Rec."Layer 7")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }
            field(UPS; Rec.UPS)
            {
                Visible = CheckForDP;
                ApplicationArea = All;
            }

        }

        addafter(Quantity)
        {
            field("Sheet Length mm"; Rec."Sheet Length mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Sheet Width mm"; Rec."Sheet Width mm")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Total GSM"; Rec."Total GSM")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Plant Production"; Rec."Plant Production")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Board Weight (Gross Weight kg)"; Rec."Board Weight (Gross Weight kg)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Board Weight Kg (Wastage)"; Rec."Board Weight Kg (Wastage)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Board Weight(Net Weight PerKg)"; Rec."Board Weight(Net Weight PerKg)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Total Weight (Gross Weight kg)"; Rec."Total Weight (Gross Weight kg)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Total Weight kg (Wastage)"; Rec."Total Weight kg (Wastage)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }
            field("Total Weight(Net Weight PerKg)"; Rec."Total Weight(Net Weight PerKg)")
            {
                Visible = CheckForDP;
                ApplicationArea = All;
                Editable = false;
            }


        }

        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
            begin
                PackEstimateSetup.Get();
                If Rec.Quantity <> 0 then begin
                    rec."Sheet Length mm" := ((Rec."Length mm" + rec."Width mm") * 2) + 40;
                    rec."Sheet Width mm" := (Rec."Height mm" + Rec."Width mm") * Rec.UPS;
                    rec."Ply Type" := PackEstimateSetup."Ply Type";


                    //rec.Flute := PackEstimateSetup."Flute Type B+C Formula";

                    Rec."Total GSM" := (Rec."Layer 1" + (Rec."Layer 2" + Rec."Layer 2" * PackEstimateSetup."Flute Type B") +
                                        Rec."Layer 3" + (Rec."Layer 4" + rec."Layer 4" * PackEstimateSetup."Flute Type C") +
                                        Rec."Layer 5" + (Rec."Layer 6" + Rec."Layer 6" * PackEstimateSetup."Flute Type B") + Rec."Layer 7");

                    Rec."Plant Production" := Rec.Quantity / Rec.UPS;

                    Rec."Board Weight (Gross Weight kg)" := (((Rec."Reel Size mm" * Rec."Sheet Length mm") / 1000000) * Rec."Total GSM" / 1000) / Rec.UPS;
                    rec."Board Weight Kg (Wastage)" := Rec."Board Weight (Gross Weight kg)" * PackEstimateSetup."Wastage Percentage";
                    rec."Board Weight(Net Weight PerKg)" := Rec."Board Weight (Gross Weight kg)" + Rec."Board Weight Kg (Wastage)";

                    Rec."Total Weight (Gross Weight kg)" := ((Rec."Reel Size mm" * Rec."Sheet Length mm") / 1000000) * Rec."Total GSM" / 1000 * Rec."Plant Production";
                    Rec."Total Weight kg (Wastage)" := Rec."Total Weight (Gross Weight kg)" * PackEstimateSetup."Wastage Percentage";
                    Rec."Total Weight(Net Weight PerKg)" := Rec."Total Weight (Gross Weight kg)" + Rec."Total Weight kg (Wastage)";
                    Rec.Modify();

                end;
            end;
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
        PackEstimateSetup: Record "Packaging Estimation Setup";



}
*/
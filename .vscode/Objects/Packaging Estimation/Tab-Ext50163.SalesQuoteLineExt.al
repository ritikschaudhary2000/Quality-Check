/*
tableextension 50163 SalesQuoteLineExt extends "sales line"
{

    fields
    {
        field(50150; "Ply Type"; Option)
        {
            Caption = '';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,3,5,7';
            OptionMembers = " ","3","5","7";
        }
        field(50151; "Carton Type"; Option)
        {
            Caption = '';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Die Cut,Regular Flap Cartons, Full Flap Cartons, One side Flap Cartons';
            OptionMembers = " ","Die Cut","Regular Flap Cartons","Full Flap Cartons","One side Flap Cartons";
        }
        field(50152; "Length mm"; Decimal)
        {

        }

        field(50153; "Width mm"; Decimal)
        {

        }
        field(50154; "Height mm"; Decimal)
        {

        }
        field(50155; "Reel Size mm"; Decimal)
        {

        }
        field(50156; "Quantity in mm"; Decimal)
        {

        }
        field(50157; "Flute"; Option)
        {
            Caption = '';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Flute Type B,Flute Type C,Flute Type E,Flute Type B+C, Flute Type E+C';
            OptionMembers = " ","Flute Type B","Flute Type C","Flute Type E","Flute Type B+C","Flute Type E+C";

            trigger OnValidate()
            begin
                //      PackagingSetup.Get();
                //    Flute := PackagingSetup."Flute Type B+C Formula";
                //  Modify(true);
            end;

        }
        field(50158; "Layer 1"; Decimal)
        {

        }
        field(50159; "Layer 2"; Decimal)
        {

        }
        field(50160; "Layer 3"; Decimal)
        {

        }
        field(50161; "Layer 4"; Decimal)
        {

        }

        field(50162; "Layer 5"; Decimal)
        {

        }

        field(50163; "Layer 6"; Decimal)
        {

        }

        field(50164; "Layer 7"; Decimal)
        {

        }
        field(50165; "UPS"; Decimal)
        {

        }
        field(50166; "Sheet Length mm"; Decimal)
        {

        }
        field(50167; "Sheet Width mm"; Decimal)
        {

        }
        field(50168; "Total GSM"; Decimal)
        {

        }
        field(50169; "Plant Production"; Decimal)
        {

        }
        field(50170; "Board Weight (Gross Weight kg)"; Decimal)
        {

        }
        field(50171; "Board Weight Kg (Wastage)"; Decimal)
        {

        }
        field(50172; "Board Weight(Net Weight PerKg)"; Decimal)
        {

        }

        field(50173; "Total Weight (Gross Weight kg)"; Decimal)
        {

        }
        field(50174; "Total Weight kg (Wastage)"; Decimal)
        {

        }
        field(50175; "Total Weight(Net Weight PerKg)"; Decimal)
        {

        }


    }
    var
        PackagingSetup: Record 50162;
        SL: Record "sales Line";

}



*/
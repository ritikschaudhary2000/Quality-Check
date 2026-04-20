
/*table 50162 "Packaging Estimation Setup"
{
    Caption = 'Packaging Estimation Setup';
    DataClassification = ToBeClassified;



    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = '';
            Editable = true;

        }
        field(2; "Flute Type B"; Decimal)
        {
            Editable = true;
        }
        field(3; "Flute Type C"; Decimal)
        {
            Editable = true;
        }
        field(4; "Flute Type E"; Decimal)
        {
            Editable = true;
        }
        field(5; "Flute Type B+C Formula"; Decimal)
        {
            Caption = '';
            Editable = true;
        }

        field(6; "Flute Type E+C Formula"; Decimal)
        {
            Caption = '';
            Editable = true;
        }
        field(7; "Ply Type"; Option)
        {
            OptionCaption = ' ,5,7,3';
            OptionMembers = " ","5","7","3";
            Editable = true;
        }
        field(8; "Wastage Percentage"; Decimal)
        {
            Caption = '';
            Editable = true;
        }

    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
*/
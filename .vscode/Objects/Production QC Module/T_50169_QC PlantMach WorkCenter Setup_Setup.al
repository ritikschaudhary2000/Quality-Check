table 50169 "QC PlantMach WorkCenter Setup"
{
    Caption = 'QC Plant Machine Work Center Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = '';
            Editable = true;
        }

        field(2; "QC WorkCenter Plant Machine 1"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Work Center"."No." where("QC Check" = const(true));
        }
        field(3; "QC WorkCenter Plant Machine 2"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Work Center"."No." where("QC Check" = const(true));
        }
        field(4; "QC WorkCenter Plant Machine 3"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Work Center"."No." where("QC Check" = const(true));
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
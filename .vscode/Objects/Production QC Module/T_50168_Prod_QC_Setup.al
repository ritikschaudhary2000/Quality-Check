table 50168 "Prod QC WorkCenter Setup"
{
    Caption = 'Prod QC WorkCenter Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Machine Center No"; Code[20])
        {
            Caption = 'No.';
            TableRelation = "Work Center"."No.";

        }
        field(2; "QC WorkCenter Check Process"; Code[20])
        {
            TableRelation = "Work Center"."No." where("QC Check" = const(true));

        }

    }
    keys
    {
        key(PK; "Machine Center No")
        {
            Clustered = true;
        }
    }
}
tableextension 50219 PurchLineExt extends "Purchase Line"
{

    fields
    {
        field(50201; "QC Check"; Boolean)
        {
            Caption = 'QC Check';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50202; "QC Reject"; Boolean)
        {
            Caption = 'QC Reject';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
}

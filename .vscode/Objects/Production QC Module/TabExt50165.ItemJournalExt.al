tableextension 50202 ItemJournalExt extends "item Journal Line"
{
    fields
    {
        field(50108; "Actual Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50109; "Estimate Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50110; "Prod QC Check"; Boolean)
        {
            DataClassification = ToBeClassified;
        }

        field(50106; "Start Time"; Time)
        {
            Caption = '';
            DataClassification = ToBeClassified;

        }
        field(50105; "End Time"; Time)
        {
            Caption = '';
            DataClassification = ToBeClassified;
        }
        field(50107; "Down Time"; Text[50])//Break time
        {
            DataClassification = ToBeClassified;
        }

        field(50111; "Total Worked Time"; Duration)
        {
            DataClassification = ToBeClassified;
        }
        field(50112; "Total RunTime in minutes"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                If Rec."Total RunTime in minutes" <> 0 then
                    Rec."Run Time" := Rec."End Time" - Rec."Start Time";//DP-22Jan2026
                Rec."Run Time (Base)" := Rec."Total RunTime in minutes";
                Rec.Modify();
            end;
        }
        field(50113; "Setup Time Calculation"; Text[50]) //ALUV-7-DP-21Jan2026
        {
            DataClassification = ToBeClassified;
            Caption = 'Setups Time';
        }


    }
}

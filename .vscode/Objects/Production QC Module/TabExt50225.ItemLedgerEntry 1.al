tableextension 50225 ItemLedgerEntry extends "Item Ledger Entry"
{
    fields
    {

        //ALUV-8 : Modermix    ALUV-8-AD-26April2026 start
        field(50114; "QC No."; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Prod QC Check "."QC No." where("Document No" = field("Document No."), "Item No." = field("Item No."), "Line No." = field("Entry No.")));
        }
        field(50115; "QC Cecked"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Prod QC Check Posted Detail"."QC Check" where("Document No" = field("Document No."), "Item No." = field("Item No."), "Line No." = field("Entry No.")));
        }
        //ALUV-8 : Modermix    ALUV-8-AD-26April2026 End
    }


}
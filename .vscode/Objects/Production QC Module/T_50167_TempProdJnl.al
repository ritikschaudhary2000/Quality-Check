Table 50167 "Temp Production Journal"
{
    Caption = 'Temp Production Journal ';
    DataClassification = ToBeClassified;
    //Permissions = tabledata "Temp Production Journal" = RIMD;

    fields
    {
        field(1; "Serial No."; Integer)
        {
            AutoIncrement = true;

        }
        field(2; "Line No."; Integer)
        {
        }

        field(3; "template Name"; Code[20])
        {

        }
        field(4; "Work Center No."; Code[20])
        {

        }
        field(5; "Actual Quantity"; Decimal)
        {

        }
        field(6; "Start Time"; Time)
        {
        }
        field(7; "End Time"; Time)
        {

        }
        field(8; "Down Time"; Text[50])
        {

        }
        field(9; "Total Worked Time"; Duration)
        {

        }
        field(10; "Total RunTime in minutes"; Decimal)
        {

        }
        field(11; "Prod QC Check"; Boolean)
        {

        }
        field(12; "Run Time"; Decimal)
        {

        }
        field(13; "Document No."; Code[20])
        {

        }
        field(14; "Setup Time Calculation"; Text[50])
        {

        }
        field(15; "Journal Batch Name"; Code[10])
        {

        }

    }
    keys
    {
        key(PK; "Serial No.")
        {
            Clustered = true;
        }
    }

}

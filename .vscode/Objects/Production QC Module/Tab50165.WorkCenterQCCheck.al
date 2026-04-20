table 50165 WorkCenter_QCCheck
{
    Caption = 'WorkCenter_QCCheck';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "QC No"; Integer)
        {
            Caption = '';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Posting Date"; Date)
        {

        }
        field(4; Time; Time)
        {

        }
        field(5; "Entry Type"; Option)
        {
            OptionCaption = ' ,Purchase, Sale, Positive Adjmt., Negative Adjmt., Transfer, Consumption, and Output';
            OptionMembers = " ","Purchase","Sale","Positive Adjmt."," Negative Adjmt.","Transfer","Consumption Output";

        }
        field(6; "Document Type"; Option)
        {
            OptionCaption = ' ,sales shipments, purchase receipts, sales returns, purchase order returns, and transfer shipments/receipts';
            OptionMembers = " ","sales shipments","purchase receipts","sales returns","purchase order returns","transfer shipments";
        }
        field(7; "Document No"; Code[20])
        {

        }
        field(8; "Type"; Option)
        {
            OptionCaption = ' ,Work Center, Machine Center, Resource';
            OptionMembers = " ","Work Center","Machine Center","Resource";
        }
        field(9; "Item No."; Code[20])
        {

        }
        field(10; "Output Quantity"; Decimal)
        {

        }
        field(11; "Packing condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";
        }
        field(12; Labeling; Option)
        {
            OptionCaption = ' ,CORRECT,INCORRECT';
            OptionMembers = " ","CORRECT","INCORRECT";
        }
        field(13; "Visual appearance"; Option)
        {
            OptionCaption = ' ,colour, contamination, foreign particles';
            OptionMembers = " ","colour","contamination","foreign particles";
        }
        field(14; "Physical count / Weighment"; Decimal)
        {

        }
        field(15; "Handling condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";

        }
        field(16; "QC Check"; Boolean)
        {

        }
        field(17; "QC Status"; Option)
        {
            OptionCaption = ' ,Pending,Approve,Reject';
            OptionMembers = " ","Pending","Pass","Fail";
        }
        field(18; "QC Reason Code"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Work Center No."; Code[20])
        {

        }
        field(20; "Work center Description"; text[100])
        {

        }
        field(21; "QC Done"; Boolean)
        {

        }
        //Palletizing fields 3400
        field(22; "Box formation"; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(23; "Bundling"; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(24; "Finishing"; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        //printing fields 400
        field(25; "Printing Remarks"; Text[100])
        {

        }
        field(26; "Box Dimensions"; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(27; "Printing Quality"; Option)
        {
            OptionCaption = ' ,Good,Bad';
            OptionMembers = " ","Good","Bad";
        }
        //Plant production 100
        field(28; "Sheet Size"; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(29; Bonding; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(30; Scoring; Option)
        {
            OptionCaption = ' ,Incorrect,Correct';
            OptionMembers = " ","Incorrect","Correct";
        }
        field(31; Remarks; Text[100])
        {

        }
        field(32; "No."; Code[20])
        {

        }
        field(33; Keyfactbox; Text[1000])
        {

        }
        field(34; "QC Category"; Option)
        {
            OptionCaption = ' ,At Production,7 days,28 Days,Client Side QC,Before production';
            OptionMembers = " ","At Production","7 days","28 Days","Client Side QC","Before production";
        }

        field(35; Slump; Text[50])
        {

        }
        field(36; Temperature; Text[50])
        {

        }








    }
    keys
    {
        key("PK"; "QC No")
        {
            Clustered = true;
        }
    }
}

Table 50163 "Prod QC Check "
{
    Caption = 'Prod QC Check ';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "QC No."; Integer)
        {
            Caption = 'QC No.';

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
        field(5; "ENtry Type"; Option)
        {
            OptionCaption = ' ,Purchase, Sale, Positive Adjmt., Negative Adjmt., Transfer, Consumption, and Output';
            OptionMembers = " ","Purchase","Sale","Positive Adjmt."," Negative Adjmt.","Transfer","Consumption Output";

        }
        field(6; "Document type"; Option)
        {
            OptionCaption = ' ,sales shipments, purchase receipts, sales returns, purchase order returns, and transfer shipments/receipts';
            OptionMembers = " ","sales shipments","purchase receipts","sales returns","purchase order returns","transfer shipments";
        }
        field(7; "Document No"; Code[20])
        {

        }
        field(8; "Item No."; Code[20])
        {

        }
        field(9; "Location Code"; Code[20])
        {

        }
        field(10; Quantity; Decimal)
        {

        }
        field(11; "Cost Amount Actual"; Decimal)
        {

        }
        field(12; "Order Type"; Option)
        {
            OptionCaption = ' , Production, Output';
            OptionMembers = " ","Production","Output";
        }
        field(13; "Issue Date"; Date)
        {

        }
        field(14; "Review Date"; Date)
        {

        }
        field(15; "vendor Invoice No."; Code[20])
        {

        }
        field(16; "Purchase Document No."; Code[20])
        {

        }
        field(17; "Packing condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";
        }
        field(18; Labeling; Option)
        {
            OptionCaption = ' ,CORRECT,INCORRECT';
            OptionMembers = " ","CORRECT","INCORRECT";
        }
        field(19; "Visual appearance"; Option)
        {
            OptionCaption = ' ,colour, contamination, foreign particles';
            OptionMembers = " ","colour","contamination","foreign particles";
        }
        field(20; "Physical count / Weighment"; Decimal)
        {

        }
        field(21; "Handling condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";

        }
        field(22; "QC Check"; Boolean)
        {

        }
        field(23; "QC Status"; Option)
        {
            OptionCaption = ' ,Pending,Approve,Reject';
            OptionMembers = " ","Pending","Pass","Fail";
        }
        field(24; "QC Reason Code"; Option)
        {
            OptionCaption = ' ,Slump too High, Slump too Low,Air Content Out of Range,Temprature too high,Incorrect mix proportions,Contamination or Segregation';
            OptionMembers = " ","Slump too High","Slump too Low","Air Content Out of Range","Temprature too high","Incorrect mix proportions","Contamination or Segregation";
        }
        field(25; Location; Code[20])
        {

        }
        field(26; "Discard Location"; Code[20])
        {

        }
        field(27; "QC Reason Codes"; Option)
        {
            OptionCaption = ' ,DIM-FAIL,PRT-DEF,SURF-DEF,BOND-FAIL,TEST-FAIL,MAT-NC,PKG-ERR,DMG,SPEC-NC';

            OptionMembers = " ","Dimensions not as per specification","Printing defects (colour / alignment / smudge)","Surface defects (scratches / stains / bubbles)","Poor bonding / pasting / delamination","Failed performance test (BST/BCT/Drop/Seal)","Material/GSM not as per requirement","Incorrect packing or labeling","Damaged goods","Not matching approved sample or customer spec";

        }
        field(28; "QC Category"; Option)
        {
            OptionCaption = ' ,At Production,7 days,28 Days,Client Side QC,Before production';
            OptionMembers = " ","At Production","7 days","28 Days","Client Side QC","Before production";
        }
        field(29; Keyfactbox; Text[1000])
        {

        }
        field(30; Slump; Text[50])
        {

        }
        field(31; Temperature; Text[50])
        {

        }

    }





    keys
    {
        key(PK; "QC No.")
        {
            Clustered = true;
        }
    }

}

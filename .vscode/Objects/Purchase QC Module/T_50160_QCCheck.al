Table 50160 "QC Check "
{
    Caption = 'QC Check ';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Quality No."; Integer)
        {
            Caption = 'QC No.';
            //  AutoIncrement = true;
        }
        field(2; "Serial No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Date; Date)
        {

        }
        field(4; Time; Time)
        {

        }
        field(5; "Document Number"; Code[50])
        {

        }
        field(6; "Material Source"; Text[100])
        {

        }
        field(7; "Supplier Name"; Text[100])
        {

        }
        field(8; "Vechile Number"; Text[50])
        {

        }
        field(9; "Grading Size"; Option)
        {
            OptionCaption = ' ,GOOD,BAD,COARSE';
            OptionMembers = " ","GOOD","BAD","COARSE";

        }
        field(10; "Free From Clay Lumps"; Option)
        {
            OptionCaption = ' ,YES,NO';
            OptionMembers = " ","YES","NO";
        }
        field(11; "Color"; Option)
        {
            OptionCaption = ' ,NORMAL,SLIGHT GREY';
            OptionMembers = " ","NORMAL","SLIGHT GREY";
        }
        field(12; Signature; Blob)
        {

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
            OptionMembers = " ","Pending","Approve","Reject";
        }
        field(24; Location; Code[20])
        {

        }
        field(25; "Discard Location"; Code[20])
        {

        }
        field(26; Quantity; Decimal)
        {

        }
        field(27; "Item No."; Code[20])
        {

        }
        field(28; "Rejection Reason"; Text[100])
        {

        }
        field(29; "Vendor Order No."; Code[20])
        {

        }
        field(30; "Posted receipt No."; Code[20])
        {

        }
        field(31; "Vendor LPO No."; Code[20])
        {

        }
        field(32; "Internal LPO No."; Code[20])
        {

        }
        field(33; "QC Done for Purchase"; Boolean)
        {

        }
        field(34; Keyfactbox; Text[1000])
        {

        }


    }

    keys
    {
        key(PK; "Quality No.")
        {
            Clustered = true;
        }
    }
    var
        purch: Page 50;
        purc: Record 39;

}

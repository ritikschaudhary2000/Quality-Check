Table 50161 "QC Check Posted Detail"
{
    Caption = 'QC Check Posted Deatil';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Quality No."; Integer)
        {
            Caption = 'QC No.';
            // AutoIncrement = true;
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
        field(6; "Material Source"; Code[50])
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
        field(16; "Posted Receipt  No"; Code[20])
        {

        }
        field(17; "Purchase Document No."; Code[20])
        {

        }
        field(18; "Packing condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";
        }
        field(19; Labeling; Option)
        {
            OptionCaption = ' ,CORRECT,INCORRECT';
            OptionMembers = " ","CORRECT","INCORRECT";
        }
        field(20; "Visual appearance"; Option)
        {
            OptionCaption = ' ,colour, contamination, foreign particles';
            OptionMembers = " ","colour","contamination","foreign particles";
        }
        field(21; "Physical count / Weighment"; Decimal)
        {

        }
        field(22; "Handling condition"; Option)
        {
            OptionCaption = ' ,GOOD,BAD';
            OptionMembers = " ","GOOD","BAD";

        }
        field(23; "QC Check"; Boolean)
        {

        }
        field(24; "QC Status"; Option)
        {
            OptionCaption = ' ,Approve,Reject';
            OptionMembers = " ","Approve","Reject";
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


}

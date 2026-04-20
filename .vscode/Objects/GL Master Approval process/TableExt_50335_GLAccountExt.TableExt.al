tableextension 50335 GLAccountExt extends "G/L Account"
{
    fields
    {
        //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
        field(50300; "SAL Approval Status"; Enum ApprovalStatus)
        {
            Caption = 'Approval Status';
            Editable = false;
            DataClassification = CustomerContent;
        }

        field(50301; "Document Type"; Enum "Approval Document Type")
        {
            Caption = 'Document Type';
            Editable = false;
            DataClassification = CustomerContent;
        }
        //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
    }
    trigger OnAfterInsert();
    var
    begin
        // if CompInfoRec.get() then;
        // if CompInfoRec."Enable for Company MSL" then
        // "Document Type" := "Document Type"::Quote;    //ALUV-6-SG-08SEP2025  //Job Quote Approval
        //Rec.Modify();
    end;

    trigger OnBeforeModify()
    var
        myInt: Integer;
    begin
        if Rec."SAL Approval Status" in [Rec."SAL Approval Status"::Approved, Rec."SAL Approval Status"::"Pending Approval"] then
            TestField("SAL Approval Status", "SAL Approval Status"::Open)
    end;

    procedure SAL_TestApprovalStatusOpen()
    begin
        if not GLAccountApprovalHandling.IsGlMasterPendingApproval(Rec) and (Rec."SAL Approval Status" <> Rec."SAL Approval Status"::Open) then begin
            if Rec."SAL Approval Status" in [Rec."SAL Approval Status"::Approved, Rec."SAL Approval Status"::"Pending Approval"] then
                TestField("SAL Approval Status", "SAL Approval Status"::Open);
        end else if (Rec."SAL Approval Status" = Rec."SAL Approval Status"::Open) and GLAccountApprovalHandling.IsGlMasterPendingApproval(Rec) then begin
            if Rec."SAL Approval Status" in [Rec."SAL Approval Status"::Approved, Rec."SAL Approval Status"::"Pending Approval"] then
                TestField("SAL Approval Status", "SAL Approval Status"::Open);
        end;
    end;

    procedure SAL_TestApprovalStatusApproved()
    begin
        //if not JobQuoteApprovalHandling.IsJobQuotePendingApproval(Rec) and (Rec."SAL Approval Status" <> Rec."SAL Approval Status"::Open) then begin
        if not GLAccountApprovalHandling.IsGlMasterPendingApproval(Rec) and (Rec."SAL Approval Status" <> Rec."SAL Approval Status"::Open) then begin
            if Rec."SAL Approval Status" <> Rec."SAL Approval Status"::Approved then
                TestField("SAL Approval Status", "SAL Approval Status"::Approved);
        end else if (Rec."SAL Approval Status" = Rec."SAL Approval Status"::Open) and GLAccountApprovalHandling.IsGlMasterPendingApproval(Rec) then begin
            if Rec."SAL Approval Status" <> Rec."SAL Approval Status"::Approved then
                TestField("SAL Approval Status", "SAL Approval Status"::Approved);
        end;
    end;

    var
        //JobQuoteApprovalHandling: Codeunit "JobQuote Workflow Evt Handling";
        GLAccountApprovalHandling: Codeunit "GLMaster Workflow Evt Handling";

        CompInfoRec: Record "Company Information";
        VisCompMSL: Boolean;
}
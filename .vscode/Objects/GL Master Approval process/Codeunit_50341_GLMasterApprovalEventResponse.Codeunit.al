codeunit 50411 "GLMaster Workflow Response"
{
    //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
    procedure OnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        GLAccount: Record "G/L Account";
        RecRef: RecordRef;
        ApprovalsMgmt: codeunit "Approvals Mgmt.";
    begin
        RecRef.Get(ApprovalEntry."Record ID to Approve");
        case RecRef.Number of
            Database::"G/L Account":
                begin
                    RecRef.SetTable("GLAccount");
                    if not ApprovalsMgmt.HasOpenOrPendingApprovalEntries(ApprovalEntry."Record ID to Approve") then begin
                        "GLAccount"."SAL Approval Status" := "GLAccount"."SAL Approval Status"::Approved;
                        "GLAccount".Modify();
                    end;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Approvals Mgmt.", 'OnRejectApprovalRequest', '', false, false)]
    procedure OnRejectApprovalRequest(var ApprovalEntry: Record "Approval Entry")
    var
        "GLAccount": Record "G/L Account";
        RecRef: RecordRef;
        ApprovalsMgmt: codeunit "Approvals Mgmt.";
    begin
        RecRef.Get(ApprovalEntry."Record ID to Approve");
        case RecRef.Number of
            Database::"G/L Account":
                begin
                    RecRef.SetTable("GLAccount");
                    "GLAccount"."SAL Approval Status" := "GLAccount"."SAL Approval Status"::Open;
                    "GLAccount".Modify();
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
    local procedure OnOpenDocument(var Handled: Boolean; RecRef: RecordRef)
    Var
        GLAccount: Record "G/L Account";
    begin
        case
             RecRef.Number of
            DATABASE::"G/L Account":
                BEGIN
                    RecRef.SetTable(GLAccount);
                    GLAccount."SAL Approval Status" := GLAccount."SAL Approval Status"::Open;
                    GLAccount.Modify();
                    Handled := true;
                END;

        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure OnReleaseDocument(var Handled: Boolean; RecRef: RecordRef)
    Var
        GLAccount: Record "G/L Account";
    begin
        case
             RecRef.Number of
            DATABASE::"G/L Account":
                BEGIN
                    RecRef.SetTable(GLAccount);
                    GLAccount."SAL Approval Status" := GLAccount."SAL Approval Status"::Approved;
                    GLAccount.Modify();
                    Handled := true;
                END;

        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    local procedure OnSetStatusToPendingApproval(var IsHandled: Boolean; var Variant: Variant; RecRef: RecordRef)
    var
        GLAccount: Record "G/L Account";
    begin
        case
             RecRef.Number of
            DATABASE::"G/L Account":
                BEGIN
                    RecRef.SetTable(GLAccount);
                    GLAccount."SAL Approval Status" := GLAccount."SAL Approval Status"::"Pending Approval";
                    GLAccount.Modify();
                    IsHandled := true;
                END;

        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', false, false)]
    local procedure OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName: Code[128])
    begin
        case ResponseFunctionName of
            workflowResponseHandling.SetStatusToPendingApprovalCode():
                workflowResponseHandling.AddResponsePredecessor(workflowResponseHandling.SetStatusToPendingApprovalCode(), workflowHandling.RunWorkflowOnSendGlMasterForApprovalCode());
            workflowResponseHandling.CancelAllApprovalRequestsCode():
                workflowResponseHandling.AddResponsePredecessor(workflowResponseHandling.CancelAllApprovalRequestsCode(), workflowHandling.RunWorkflowOnCancelGlMasterForApprovalCode());
            workflowResponseHandling.OpenDocumentCode():
                workflowResponseHandling.AddResponsePredecessor(workflowResponseHandling.OpenDocumentCode(), workflowHandling.RunWorkflowOnSendGlMasterForApprovalCode());
        end

    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Page Management", 'OnConditionalCardPageIDNotFound', '', true, true)]
    local procedure OnConditionalCardPageIDNotFound(RecordRef: RecordRef; var CardPageID: Integer)
    begin
        case RecordRef.Number of
            Database::"G/L Account":
                CardPageID := Page::"G/L Account Card";
        end;
    end;





    var
        workflowResponseHandling: Codeunit "Workflow Response Handling";
        workflowHandling: Codeunit "GLMaster Workflow Evt Handling";

}
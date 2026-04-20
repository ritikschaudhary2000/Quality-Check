codeunit 50412 "GLMaster Approval Mgmt"
{
    //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
    trigger OnRun()
    begin

    end;

    [IntegrationEvent(false, false)]
    procedure OnSendRequestForApproval(Var GlMaster: Record "G/L Account")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnCancelRequestForApproval(Var GlMaster: Record "G/L Account")
    begin
    end;

    procedure OpenApprovalsGLAccount(GlMaster: Record "G/L Account")//chk for GL doc type
    begin
        RunWorkflowEntriesPage(
            GlMaster.RecordId(), DATABASE::"G/L Account", GlMaster."Document Type"::Order, GlMaster."No.");
    end;

    procedure RunWorkflowEntriesPage(RecordIDInput: RecordID; TableId: Integer; DocumentType: Enum "Approval Document Type"; DocumentNo: Code[20])
    var
        ApprovalEntry: Record "Approval Entry";
        WorkflowWebhookEntry: Record "Workflow Webhook Entry";
        Approvals: Page Approvals;
        WorkflowWebhookEntries: Page "Workflow Webhook Entries";
        ApprovalEntries: Page "Approval Entries";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        //OnBeforeRunWorkflowEntriesPage(RecordIDInput, TableId, DocumentType, DocumentNo, IsHandled);
        if IsHandled then
            exit;

        // if we are looking at a particular record, we want to see only record related workflow entries
        if DocumentNo <> '' then begin
            ApprovalEntry.SetRange("Record ID to Approve", RecordIDInput);
            WorkflowWebhookEntry.SetRange("Record ID", RecordIDInput);
            // if we have flows created by multiple applications, start generic page filtered for this RecordID
            if not ApprovalEntry.IsEmpty() and not WorkflowWebhookEntry.IsEmpty() then begin
                Approvals.Setfilters(RecordIDInput);
                Approvals.Run();
            end else begin
                // otherwise, open the page filtered for this record that corresponds to the type of the flow
                if not WorkflowWebhookEntry.IsEmpty() then begin
                    WorkflowWebhookEntries.Setfilters(RecordIDInput);
                    WorkflowWebhookEntries.Run();
                    exit;
                end;

                if not ApprovalEntry.IsEmpty() then begin
                    ApprovalEntries.SetRecordFilters(TableId, DocumentType, DocumentNo);
                    ApprovalEntries.Run();
                    exit;
                end;

                // if no workflow exist, show (empty) joint workflows page
                Approvals.Setfilters(RecordIDInput);
                Approvals.Run();
            end
        end else
            // otherwise, open the page with all workflow entries
            Approvals.Run();
    end;

    var
        myInt: Integer;
}
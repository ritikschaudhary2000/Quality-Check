codeunit 50410 "GLMaster Workflow Evt Handling"
{
    //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
    trigger OnRun()
    begin

    end;


    procedure RunWorkflowOnSendGlMasterForApprovalCode(): code[128]
    begin
        exit('RUNWORKFLOWONSENDGlMasterFORAPPROVAL')
    end;

    procedure RunWorkflowOnCancelGlMasterForApprovalCode(): code[128]
    begin
        exit('RUNWORKFLOWONCANCELGlMasterFORAPPROVAL')
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', true, true)]
    local procedure OnAddWorkflowEventsToLibrary()
    begin
        workflowEventHandling.AddEventToLibrary(RunWorkflowOnSendGlMasterForApprovalCode(), DATABASE::"G/L Account", GlMasterSendApproval, 0, false);
        workflowEventHandling.AddEventToLibrary(RunWorkflowOnCancelGlMasterForApprovalCode(), DATABASE::"G/L Account", GlMasterCancelApproval, 0, false);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GlMaster Approval Mgmt", 'OnSendRequestForApproval', '', false, false)]
    local procedure OnSendRequestForApproval(var GlMaster: Record "G/L Account")
    begin
        workflowMgt.HandleEvent(RunWorkflowOnSendGlMasterForApprovalCode, GlMaster);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GlMaster Approval Mgmt", 'OnCancelRequestForApproval', '', false, false)]
    local procedure OnCancelRequestForApproval(var GlMaster: Record "G/L Account")
    begin
        workflowMgt.HandleEvent(RunWorkflowOnCancelGlMasterForApprovalCode, GlMaster);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', false, false)]
    local procedure OnAddWorkflowEventPredecessorsToLibrary(EventFunctionName: Code[128])
    begin
        case EventFunctionName of
            RunWorkflowOnCancelGlMasterForApprovalCode():
                workflowEventHandling.AddEventPredecessor(RunWorkflowOnCancelGlMasterForApprovalCode(), RunWorkflowOnSendGlMasterForApprovalCode);
            workflowEventHandling.RunWorkflowOnApproveApprovalRequestCode():
                workflowEventHandling.AddEventPredecessor(workflowEventHandling.RunWorkflowOnRejectApprovalRequestCode(), RunWorkflowOnSendGlMasterForApprovalCode())
        end;
    end;

    procedure isGlMasterApprovalWorkflowEnabled(var GlMaster: Record "G/L Account"): Boolean
    var
        IsHandled: Boolean;
    begin
        exit(workflowMgt.CanExecuteWorkflow(GlMaster, RunWorkflowOnSendGlMasterForApprovalCode()))
    end;


    procedure IsGlMasterPendingApproval(var GlMaster: Record "G/L Account"): Boolean
    var
        myInt: Integer;
    begin

        exit(isGlMasterApprovalWorkflowEnabled(GlMaster));
        if (GlMaster."SAL Approval Status" <> GlMaster."SAL Approval Status"::Open) then exit(false);// Check
    end;



    procedure CheckInvcomingApprovalWorkFlowEnabled(var GlMaster: Record "G/L Account"): Boolean
    begin
        if not IsGlMasterPendingApproval(GlMaster) then error(GlMasterApprovalExistEr);
        exit(true)
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    procedure OnPopulateApprovalEntryArgument(var ApprovalEntryArgument: Record "Approval Entry"; var RecRef: RecordRef;
                                                WorkflowStepInstance: Record "Workflow Step Instance")
    var
        GlMasterHeader: Record "G/L Account";
    begin
        case RecRef.Number of
            Database::"G/L Account":
                begin
                    ApprovalEntryArgument.Init();
                    RecRef.SetTable(GlMasterHeader);
                    ApprovalEntryArgument."Table ID" := Database::"G/L Account";
                    ApprovalEntryArgument."Record ID to Approve" := RecRef.RecordId;
                    ApprovalEntryArgument."Approval Code" := WorkflowStepInstance."Workflow Code";
                    ApprovalEntryArgument."Workflow Step Instance ID" := WorkflowStepInstance.ID;
                    //ApprovalEntryArgument."Document Type" := ApprovalEntryArgument."Document Type"::Order;//dp
                    ApprovalEntryArgument."Document No." := GlMasterHeader."No.";
                    //ApprovalEntryArgument."Currency Code" := ProgressBillingHeader."Currency Code";
                end;
        end;
    end;

    var
        workflowMgt: Codeunit "Workflow Management";
        workflowEventHandling: Codeunit "Workflow Event Handling";
        GlMasterSendApproval: Label ' GL Master Approval Requested';
        GlMasterCancelApproval: Label ' GL Master Approval Cancelled';
        GlMasterApprovalExistEr: Label 'No Approval Workflow For This Document';
        //TEST Commit
}
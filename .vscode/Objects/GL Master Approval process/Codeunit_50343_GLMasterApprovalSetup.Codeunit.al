codeunit 50413 "GLMaster workflow Setup"
{
    //ALUV-6-DP-28DEC2025 //GL ACCOUNT Approval
    trigger OnRun()
    begin

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Setup", 'OnAddWorkflowCategoriesToLibrary', '', true, true)]
    local procedure OnAddWorkflowCategoriesToLibrary()
    begin
        workflowsetup.InsertWorkflowCategory(workflowCategoryCode, workflowCategoryDesc);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Setup", 'OnAfterInsertApprovalsTableRelations', '', false, false)]
    local procedure OnAfterInsertApprovalsTableRelations()
    begin
        workflowsetup.InsertTableRelation(Database::"G/L Account", 0, DATABASE::"Approval Entry", approvalEntry.FieldNo("Record ID to Approve"));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Setup", 'OnInsertWorkflowTemplates', '', true, true)]
    local procedure OnInsertWorkflowTemplates()
    begin
        InsertGLAccountTemplate()
    end;

    procedure InsertGLAccountTemplate()
    var
        workflow: record Workflow;
    begin
        workflowsetup.InsertWorkflowTemplate(workflow, WorkflowTemplateCode, WorkflowTemplateDesc, workflowCategoryCode);
        InsertGLAccountApprovalWorkFlowDetails(workflow);

        workflowsetup.MarkWorkflowAsTemplate(workflow);
    end;

    procedure InsertGLAccountApprovalWorkFlowDetails(var workflow: record Workflow)
    var
        WorkflowStepArgument: Record "Workflow Step Argument";
        BlankDateFormula: DateFormula;
        workflowEventHandling: Codeunit "GLMaster Workflow Evt Handling";
        GLAccount: record "G/L Account";

    begin
        workflowsetup.InitWorkflowStepArgument(WorkflowStepArgument, WorkflowStepArgument."Approver Type"::Approver, WorkflowStepArgument."Approver Limit Type"::"Direct Approver", 0, '', BlankDateFormula, true);


        workflowsetup.InsertDocApprovalWorkflowSteps(workflow, BuildGLAccountTypeConditions(GLAccount."SAL Approval Status"::Open), workflowEventHandling.RunWorkflowOnSendGlMasterForApprovalCode(),
        BuildGLAccountTypeConditions(GLAccount."SAL Approval Status"::"Pending Approval"), workflowEventHandling.RunWorkflowOnCancelGlMasterForApprovalCode(), WorkflowStepArgument, true);
    end;

    local procedure BuildGLAccountTypeConditions(Status: Enum ApprovalStatus): Text

    var
        GLAccount: Record "G/L Account";
    begin
        GLAccount.SetRange(GLAccount."SAL Approval Status", Status);
        exit(StrSubstNo(WorkFlowCond, workflowsetup.Encode((GLAccount.GetView(false)))));
    end;


    var
        workflowsetup: Codeunit "Workflow Setup";
        approvalEntry: Record "Approval Entry";
        WorkflowTemplateCode: TextConst ENU = 'GLAccountTmp';
        WorkflowTemplateDesc: TextConst ENU = 'GLAccount Workflow Template';
        workflowCategoryCode: TextConst ENU = 'GLAccountCat';
        workflowCategoryDesc: TextConst ENU = 'GLAccount Workflow Category';
        WorkFlowCond: label '<?xml version="1.0" encoding="utf-8" standalone="yes"?><ReportParameters><DataItems><DataItem name="GL Account">%1</DataItem></DataItems></ReportParameters>', Locked = true;

}
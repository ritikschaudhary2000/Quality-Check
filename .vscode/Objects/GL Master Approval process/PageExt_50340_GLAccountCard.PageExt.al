
pageextension 50340 GLAccountCard extends "G/L Account Card"
{
    layout
    {
        addafter(Balance)
        {
            field("SAL Approval Status"; Rec."SAL Approval Status")  //ALUV-6-SG-08SEP2025  //Job Quote Approval
            {
                ApplicationArea = all;
                ToolTip = '';
                //Visible = VisCompMSL;
            }
        }
    }

    actions
    {
        //ALUV-6-SG-08SEP2025  //Job Quote Approval
        addafter("&Balance")
        {
            group("Approval")
            {
                //Visible = VisCompMSL;
                Caption = 'Approval';

                action(Approvals)
                {
                    AccessByPermission = TableData "Approval Entry" = R;
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    Caption = 'Approvals';
                    Image = Approvals;
                    //Visible = VisCompMSL;
                    ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';

                    trigger OnAction()
                    var
                        PageApprovalEntries: Page "Approval Entries";
                        RecApprovalEntry: Record "Approval Entry";
                        RecJobQuoteHeader: Record "G/L Account";
                    //NS_Workflow: Codeunit "WorkFlow Progress Payment";
                    begin

                        GLAccountApprovalsMgnt.OpenApprovalsGLAccount(Rec);
                        // RecApprovalEntry.Reset();
                        // RecApprovalEntry.SetRange("Approver ID", 'TESTUSER');
                        // RecApprovalEntry.SetFilter(Status, '%1', RecApprovalEntry.Status::Open);
                        // PageApprovalEntries.SetTableView(RecApprovalEntry);
                        // PageApprovalEntries.Run();
                    end;
                }

                action(RequestApproval)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = New;
                    //Visible = VisCompMSL;
                    Enabled = NOT OpenApprovalEntiesExist AND CanRequestApprovalForWorkflow;

                    trigger OnAction()
                    var
                    // JobQuoteLine: Record "G/L Account";
                    begin
                        //Rec.TestField("NS_Period To");

                        if GLAccountApprovalHandling.CheckInvcomingApprovalWorkFlowEnabled(Rec) then
                            GLAccountApprovalsMgnt.OnSendRequestForApproval(Rec);

                    end;
                }

                action(CancelApproval)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = New;
                    ToolTip = 'Cancel the approval request.';
                    //Visible = VisCompMSL;
                    Enabled = CanCancelApprovalForRecord OR CanRequestApprovalForWorkflow;

                    trigger OnAction()
                    begin

                        GLAccountApprovalsMgnt.OnCancelRequestForApproval(Rec);

                    end;
                }
                action(Reopen)
                {
                    ApplicationArea = Basic, Suite;
                    Promoted = true;
                    PromotedCategory = new;
                    //Visible = VisCompMSL;
                    Caption = 'Reopen Approval Re&quest';
                    Image = Quote;
                    ToolTip = 'Set Approval Status as Open in case of Approval Status is not Open and Rejected.';
                    trigger OnAction();
                    var
                    // JobHeaderQuote: Record "G/L Account";
                    begin
                        //if JobQuoteApprovalHandling.CheckInvcomingApprovalWorkFlowEnabled(Rec) then begin
                        if (Rec."SAL Approval Status" = Rec."SAL Approval Status"::Approved) then begin
                            Rec."SAL Approval Status" := Rec."SAL Approval Status"::Open;
                            Rec.Modify();
                            CurrPage.Update();
                        end
                    end;
                    //end;
                }
            }

        }
        //ALUV-6-SG-08SEP2025 End  //Job Quote Approval
        /*
       modify(ConvertToJobDetail)
       {
           trigger OnBeforeAction()
           var
           begin

               // if CompInfoRec.get() then;
               // if CompInfoRec."Enable for Company MSL" then
               Rec.SAL_TestApprovalStatusApproved();
           end;
       }


       modify(CreateRevision)
       {
           trigger OnBeforeAction()
           var
           begin

               // if CompInfoRec.get() then;
               // if CompInfoRec."Enable for Company MSL" then
               Rec.SAL_TestApprovalStatusOpen();
           end;
       }
       modify("Scope of Work")
       {
           trigger OnBeforeAction()
           var
           begin

               // if CompInfoRec.get() then;
               // if CompInfoRec."Enable for Company MSL" then
               Rec.SAL_TestApprovalStatusOpen();
           end;
       }
*/
    }

    var
        CanCancelApprovalForWorkflow: Boolean;
        CanCancelApprovalForRecord: Boolean;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CanRequestApprovalForWorkflow: Boolean;
        OpenApprovalEntiesExist: Boolean;
        OpenApprovalEntriesForCurrUser: Boolean;
        GLAccountApprovalsMgnt: codeunit "GLMaster Approval Mgmt";
        GLAccountApprovalHandling: Codeunit "GLMaster Workflow Evt Handling";
        workflowWebHookMgnt: Codeunit "Workflow Webhook Management";
        gPageEditable, GroupVisable : boolean;
        //WorkFlowSetup: record "Workflow setup";
        CompInfoRec: Record "Company Information";
        VisCompMSL: Boolean;


    /// <summary>
    /// UpdateApprovalsProps.
    /// </summary>
    /// <returns>Return value of type begin.</returns>
    procedure UpdateApprovalsProps()
    begin
        OpenApprovalEntriesForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(rec.RecordId);
        OpenApprovalEntiesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        workflowWebHookMgnt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForWorkflow, CanCancelApprovalForWorkflow);

    end;

    trigger OnOpenPage()
    var
    begin
        // gPageEditable := Rec."PP Approval Status" <> Rec."PP Approval Status"::Approved;
        // if WorkFlowSetup.Get() then
        //     GroupVisable := WorkFlowSetup."Progress Payment Published";
        // Clear(VisCompMSL);
        // if CompInfoRec.get() then;
        // VisCompMSL := CompInfoRec."Enable for Company MSL";
    end;

    trigger OnAfterGetRecord()
    begin
        // Clear(VisCompMSL);
        // if CompInfoRec.get() then;
        // VisCompMSL := CompInfoRec."Enable for Company MSL";
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // if CompInfoRec.get() then;
        // if CompInfoRec."Enable for Company MSL" then
        UpdateApprovalsProps();
        // CurrPage.Update();//KC-27Jan2025
    end;


}
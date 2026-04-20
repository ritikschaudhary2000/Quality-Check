codeunit 50160 EventSubscriber
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterFinalizePosting, '', false, false)]

    local procedure OnAfterFinalizePosting(var PurchHeader: Record "Purchase Header"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var ReturnShptHeader: Record "Return Shipment Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PreviewMode: Boolean; CommitIsSupressed: Boolean)
    var
        QCCheckPostedDetail: Record "QC Check Posted Detail";
        QCCheck: Record "QC Check ";
        QualityNo2: Integer;
        PurchRecLine: Record "Purch. Rcpt. Line";
        QCChecking: Record "QC Check ";
        Puch: Codeunit "Purch.-Post (Yes/No)";
        PU: Codeunit 90;
        QCchk: Page 50;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;
        QCCheckDialog: page "QC Check Dialog";
        QualityNo1: Integer;
        PRH: Record "Purch. Rcpt. Header";
        PRL: Record "Purch. Rcpt. Line";
    begin
        //Code for QC check details++++++ start
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";



        If (CheckForDP OR CheckForEP OR CheckForMM) = true then begin
            PRH.Reset;
            //PRH.Get(PurchRcptHeader."No.");
            PRH.SetRange("No.", PurchRcptHeader."No.");
            If PRH.FindFirst() then begin
                repeat
                    PurchRecLine.SetRange("Document No.", PRH."No.");
                    PurchRecLine.SetFilter(Type, '%1', PurchRecLine.Type::Item);
                    If PurchRecLine.FindSet() then begin
                        repeat
                            QCCheck.Reset;
                            QCCheck.setrange(QCCheck."Purchase Document No.", PurchHeader."No.");
                            If QCCheck.FindSet() then begin
                                QCCheck."Vendor Order No." := PRH."Vendor Order No.";
                                QCCheck."Posted receipt No." := PRH."No.";
                                QCCheck."Vendor LPO No." := PRH."Vendor Order No.";
                                QCCheck."Internal LPO No." := PRH."Order No.";
                                //For Modern Mix
                                QCCheck."Material Source" := QCCheck."Material Source";
                                QCCheck."vendor Invoice No." := PurchHeader."vendor Invoice No.";
                                QCCheck."Grading Size" := QCCheck."Grading Size";
                                QCCheck."Free From Clay Lumps" := QCCheck."Free From Clay Lumps";
                                QCCheck.Color := QCCheck.Color;
                                QCCheck."Document Number" := QCCheck."Document Number";
                                QCCheck."QC Status" := QCCheck."QC Status";
                                QCCheck."QC Check" := QCCheck."QC Check";
                                QCCheck."Vechile Number" := PurchRecLine."Vehicle No.";
                                QCCheck.Modify();
                            end;
                        //For Modern Mix end                           
                        until PurchRecLine.Next = 0;
                        //Code for QC Check detail-----end
                    end;
                until PurchRcptHeader.next = 0;
            end;
        end;

        /*
        //Code for Posted QC Check
        QCCheckPostedDetail.Reset();
        IF QCCheckPostedDetail.FindLast() then begin
            QualityNo2 := QCCheck."Quality No." + 1;
        end;


        QCCheck.SetRange("Purchase Document No.", PurchHeader."No.");
        QCCheck.SetRange("vendor Invoice No.", PurchHeader."Vendor Invoice No.");
        IF QCCheck.FindFirst() then
            repeat
                QCCheckPostedDetail.Init();
                QCCheckPostedDetail."Quality No." := QualityNo2;
                QCCheckPostedDetail."Serial No." := QCCheck."Serial No.";
                QCCheckPostedDetail.Date := PurchHeader."Posting Date";
                QCCheckPostedDetail.Time := Time;
                QCCheckPostedDetail."Material Source" := QCCheck."Material Source";
                QCCheckPostedDetail."Supplier Name" := QCCheck."Supplier Name";
                QCCheckPostedDetail."vendor Invoice No." := QCCheck."vendor Invoice No.";
                QCCheckPostedDetail."Purchase Document No." := PurchHeader."No.";
                QCCheckPostedDetail."Grading Size" := QCCheck."Grading Size";
                QCCheckPostedDetail."Free From Clay Lumps" := QCCheck."Free From Clay Lumps";
                QCCheckPostedDetail.Color := QCCheck.Color;
                QCCheckPostedDetail."Document Number" := QCCheck."Document Number";
                QCCheckPostedDetail."QC Status" := QCCheck."QC Status";
                QCCheckPostedDetail."QC Check" := QCCheck."QC Check";
                QCCheckPostedDetail.Location := QCCheck.Location;
                QCCheckPostedDetail."Discard Location" := QCCheck."Discard Location";
                // QCCheckPostedDetail."Posted Receipt  No" := PurchRcptHeader."No.";
                Commit;
                QCCheckPostedDetail.Insert();
                QualityNo2 += QualityNo2;

            until QCCheck.next = 0;


*/
    end;

    //ALUV-8-DP-16Apr-26--st
    /*[EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure OnBeforePostPurchaseDoc(
            var PurchaseHeader: Record "Purchase Header";
            PreviewMode: Boolean;
            var IsHandled: Boolean);
    // var SuppressCommit: Boolean)  */
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnBeforeOnRun', '', false, false)]
    local procedure OnBeforeOnRun(var PurchaseHeader: Record "Purchase Header")
    var
        QCCheckPostedDetail: Record "QC Check Posted Detail";
        QCCheck: Record "QC Check ";
        QualityNo2: Integer;
        PurchRecLine: Record "Purch. Rcpt. Line";
        QCChecking: Record "QC Check ";
        Puch: Codeunit "Purch.-Post (Yes/No)";
        PU: Codeunit 90;
        QCchk: Page 50;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;
        QCCheckDialog: page "QC Check Dialog";
        QualityNo1: Integer;
        PRH: Record "Purch. Rcpt. Header";
        PRL: Record "Purch. Rcpt. Line";
        PH: Record "Purchase Header";
        PL: Record "Purchase Line";
    begin
        //Code for QC check details++++++ start
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";

        // Only for Order
        if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order then
            exit;

        // Check if QC already done
        QCCheck.Reset();
        QCCheck.SetRange("Purchase Document No.", PurchaseHeader."No.");
        QCCheck.SetRange("QC Done for Purchase", true);
        if not QCCheck.FindFirst() then begin


            If (CheckForDP OR CheckForEP OR CheckForMM) = true then begin
                // Create QC entries
                CreateQCEntries(PurchaseHeader);

                Error('Please do QC first. QC entries have been created.');
            end;
        end;
    end;
    // end;
    //ALUV-8-DP-16Apr-26--end

    local procedure CreateQCEntries(PurchaseHeader: Record "Purchase Header");
    var
        PH: Record "Purchase Header";
        PL: Record "Purchase Line";
        QCCheck: Record "QC Check ";
        QualityNo1: Integer;
    begin

        QCCheck.Reset();
        IF QCCheck.FindLast() then begin
            QualityNo1 := QCCheck."Quality No." + 1;
        end;

        PH.Reset;
        //PH.Get(PurchaseHeader."No.");
        PH.SetRange("No.", PurchaseHeader."No.");
        If PH.FindFirst() then begin
            repeat
                PL.SetRange("Document No.", PH."No.");
                PL.SetFilter(Type, '%1', PL.Type::Item);
                If PL.FindSet() then begin
                    repeat
                        //  IF PurchLine."QC Check" = false then begin
                        QCCheck.Init;
                        QCCheck."Quality No." := QualityNo1;
                        QCCheck."Serial No." := PL."Line No.";
                        QCCheck.Date := PH."Posting Date";
                        QCCheck.Time := Time;
                        QCCheck."Material Source" := PL.Description;
                        QCCheck."Supplier Name" := PH."Buy-from Vendor Name";
                        //QCCheck."vendor Invoice No." := PurchRcptHeader."Vendor Invoice No.";
                        QCCheck."Purchase Document No." := PH."No.";//PHNUMBER
                                                                    //QCCheck."QC Check" := true;
                        QCCheck.Location := PL."Location Code";
                        QCCheck.Quantity := PL.Quantity;
                        QCCheck."Item No." := PL."No.";
                        QCCheck."Vendor Order No." := PH."Vendor Order No.";
                        // QCCheck."Posted receipt No." := PRH."No.";
                        QCCheck."Vendor LPO No." := PH."Vendor Order No.";
                        //  QCCheck."Internal LPO No." := PH."Order No.";

                        //For Modern Mix
                        //QCCheckPostedDetail."Material Source" := QCCheck."Material Source";
                        QCCheck."vendor Invoice No." := PH."vendor Invoice No.";
                        QCCheck."Purchase Document No." := PH."No.";
                        QCCheck."Vechile Number" := PL."Vehicle No.";
                        //For Modern Mix end
                        //Commit();
                        QCCheck.Insert();
                        QualityNo1 += 1;
                        Commit();
                    until PL.Next = 0;
                    //Code for QC Check detail-----end
                end;
            until PH.next = 0;
        end;
    end;


    //ALUV-7-DP-25mar26--st
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", 'OnAfterPostedWhseRcptLineInsert', '', false, false)]
    local procedure OnAfterPostedWhseRcptLineInsert(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        QCCheck: Record "QC Check ";
        QualityNo: Integer;
        RecComInfo: Record "Company Information";
        TempWhseReceiptLine: Record "Warehouse Receipt Line" temporary;
        PurchRecLine: Record "Purch. Rcpt. Line";
        PRH: Record "Purch. Rcpt. Header";
        QualityNo1: Integer;
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;

    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";

        QCCheck.Reset();
        IF QCCheck.FindLast() then begin
            QualityNo1 := QCCheck."Quality No." + 1;
        end;

        // Process each line
        // TempWhseReceiptLine := PostedWhseReceiptLine;
        PRH.Reset;
        PRH.SetRange("No.", PostedWhseReceiptLine."Posted Source No.");
        if PRH.FindSet() then begin
            repeat
                PurchRecLine.SetRange("Document No.", PRH."No.");
                PurchRecLine.SetFilter(Type, '%1', PurchRecLine.Type::Item);
                // PurchRecLine.SetFilter(Quantity, '<>=%1', 0);
                If PurchRecLine.FindSet() then begin
                    repeat
                        //  IF PurchLine."QC Check" = false then begin
                        QCCheck.Init;
                        QCCheck."Quality No." := QualityNo1;
                        QCCheck."Serial No." := PurchRecLine."Line No.";
                        QCCheck.Date := PurchRecLine."Posting Date";
                        QCCheck.Time := Time;
                        QCCheck."Material Source" := PurchRecLine.Description;
                        QCCheck."Supplier Name" := PRH."Buy-from Vendor Name";
                        //QCCheck."vendor Invoice No." := PurchRcptHeader."Vendor Invoice No.";
                        // QCCheck."Purchase Document No." := PRH."No.";
                        //QCCheck."QC Check" := true;
                        QCCheck.Location := PurchRecLine."Location Code";
                        QCCheck.Quantity := PurchRecLine.Quantity;
                        QCCheck."Item No." := PurchRecLine."No.";
                        QCCheck."Vendor Order No." := PRH."Vendor Order No.";
                        QCCheck."Posted receipt No." := PRH."No.";
                        QCCheck."Vendor LPO No." := PRH."Vendor Order No.";
                        QCCheck."Internal LPO No." := PRH."Order No.";

                        //For Modern Mix
                        // QCCheckPostedDetail."Material Source" := QCCheck."Material Source";

                        // QCCheck."vendor Invoice No." := PurchHeader."vendor Invoice No.";
                        // QCCheck."Purchase Document No." := PurchHeader."No.";
                        QCCheck."Grading Size" := QCCheck."Grading Size";
                        QCCheck."Free From Clay Lumps" := QCCheck."Free From Clay Lumps";
                        QCCheck.Color := QCCheck.Color;
                        QCCheck."Document Number" := QCCheck."Document Number";
                        QCCheck."QC Status" := QCCheck."QC Status";
                        QCCheck."QC Check" := QCCheck."QC Check";
                        QCCheck."Vechile Number" := PurchRecLine."Vehicle No.";

                        //For Modern Mix end
                        Commit();
                        QCCheck.Insert();
                        QualityNo1 += 1;

                    //PurchRecLine."QC Check" := true;
                    // PurchRecLine.Modify();
                    //end;

                    until PurchRecLine.Next = 0;

                    //Code for QC Check detail-----end
                end;
            until TempWhseReceiptLine.next = 0;
        end;
    end;

    //ALUV-7-DP-25mar26--end

    //Estimation Cost Calculation customize field data update on quantity uopdation

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", 'OnAfterGetRefTable', '', false, false)]
    local procedure OnAfterGetRefTable(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        WCQC: Record WorkCenter_QCCheck;
        QCCheck: Record "QC Check ";

    begin
        case DocumentAttachment."Table ID" of
            Database::WorkCenter_QCCheck:
                begin
                    RecRef.Open(Database::"WorkCenter_QCCheck");
                    wcqc.Reset();
                    wcqc.SetRange(Keyfactbox, DocumentAttachment."No.");
                    if wcqc.FindFirst() then begin
                        RecRef.GetTable(wcqc);
                    end;
                end;

            Database::"QC Check ":
                begin
                    RecRef.Open(Database::"WorkCenter_QCCheck");
                    QCCheck.Reset();
                    QCCheck.SetRange(Keyfactbox, DocumentAttachment."No.");
                    if QCCheck.FindFirst() then begin
                        RecRef.GetTable(QCCheck);
                    end;
                end;

        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", 'OnAfterTableHasNumberFieldPrimaryKey', '', false, false)]
    local procedure OnAfterTableHasNumberFieldPrimaryKey(TableNo: Integer; var FieldNo: Integer; var Result: Boolean)
    var
        WCQC: Record WorkCenter_QCCheck;
        QCCheck: Record "QC Check ";
    begin
        case TableNo of
            Database::WorkCenter_QCCheck:
                begin
                    FieldNo := 33;
                    Result := true;
                end;

            Database::"QC Check ":
                begin
                    FieldNo := 34;
                    Result := true;
                end;



        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforePerformManualRelease, '', false, false)]
    local procedure OnBeforePerformManualRelease(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        DocAttachment: Record "Document Attachment";
        RecRef: RecordRef;
        HasAttachments: Boolean;
        CheckForMM: Boolean;
        RecComInfo: Record "Company Information";
        page: Page "Sales Order";

    begin
        //Sales order one attachment is mandatory without this it cannot be sent for approval
        Clear(CheckForMM);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        If CheckForMM = true then begin
            RecRef.GETTABLE(SalesHeader);
            DocAttachment.SetRange("Table ID", RecRef.NUMBER);
            DocAttachment.SetRange("No.", SalesHeader."No.");
            if DocAttachment.FindSet() then
                HasAttachments := true
            else
                HasAttachments := false;
            if not HasAttachments then
                Error('Please attach at least one document to the Sales Order before proceeding.'); // Or use Message('No attachments found.');
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", OnBeforeCheckSalesApprovalPossible, '', false, false)]

    local procedure OnBeforeCheckSalesApprovalPossible(var SalesHeader: Record "Sales Header"; var Result: Boolean; var IsHandled: Boolean)

    var
        DocAttachment: Record "Document Attachment";
        RecRef: RecordRef;
        HasAttachments: Boolean;
        CheckForMM: Boolean;
        RecComInfo: Record "Company Information";
        page: Page "Sales Order";

    begin
        //Sales order one attachment is mandatory without this it cannot be sent for approval

        Clear(CheckForMM);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        If CheckForMM = true then begin
            RecRef.GETTABLE(SalesHeader);
            DocAttachment.SetRange("Table ID", RecRef.NUMBER);
            DocAttachment.SetRange("No.", SalesHeader."No.");
            if DocAttachment.FindSet() then
                HasAttachments := true
            else
                HasAttachments := false;
            if not HasAttachments then
                Error('Please attach at least one document to the Sales Order before proceeding.'); // Or use Message('No attachments found.');
        end;
    end;

    /* Event merge in main extension on //ALUV-8-DP31Dec2025---start  merging of extension code in main branch

        //NTZDP18Dec25
        [EventSubscriber(ObjectType::Table, Database::Opportunity, OnCreateQuoteOnAfterSalesHeaderInsert, '', false, false)]
        local procedure OnCreateQuoteOnAfterSalesHeaderInsert(var SalesHeader: Record "Sales Header"; var Opportunity: Record Opportunity)
        var
            CompInfoRec: Record "Company Information";
            SalesRecSetup: Record "Sales & Receivables Setup";
        begin
            CompInfoRec.Get();
            if (CompInfoRec."Enable for Company MM" = true) then
                if SalesRecSetup.Get() then begin
                    SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition";
                    SalesHeader.Notes := SalesRecSetup.Notes;
                    SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirement";

                    If Opportunity."Dry Mix Item" = true then begin
                        SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition DryMixItem";
                        SalesHeader.Notes := SalesRecSetup."Notes for DryMix Item";
                        SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;
                    If Opportunity."Cash Customer" = true then begin
                        SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition CashCustomer";
                        SalesHeader.Notes := SalesRecSetup."Notes for Cash Customer";
                        SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;
                end;
        end;

        //NTZDP18Dec25
        [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order (Yes/No)", OnAfterSalesQuoteToOrderRun, '', false, false)]
        local procedure OnAfterSalesQuoteToOrderRun(var SalesHeader2: Record "Sales Header"; var SalesHeader: Record "Sales Header")
        var
            CompInfoRec: Record "Company Information";
            SalesRecSetup: Record "Sales & Receivables Setup";
        begin
            CompInfoRec.Get();
            if (CompInfoRec."Enable for Company MM" = true) then
                if SalesRecSetup.Get() then begin
                    SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition";
                    SalesHeader.Notes := SalesRecSetup.Notes;
                    SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirement";

                    If SalesHeader."Dry Mix Item" = true then begin
                        SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition DryMixItem";
                        SalesHeader.Notes := SalesRecSetup."Notes for DryMix Item";
                        SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;
                    If SalesHeader."Cash Customer" = true then begin
                        SalesHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition CashCustomer";
                        SalesHeader.Notes := SalesRecSetup."Notes for Cash Customer";
                        SalesHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;

                end;
        end;

        //NTZDP18Dec25
        [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Invoice", OnBeforeInsertSalesInvoiceHeader, '', false, false)]
        local procedure OnBeforeInsertSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Header"; QuoteSalesHeader: Record "Sales Header")
        var
            CompInfoRec: Record "Company Information";
            SalesRecSetup: Record "Sales & Receivables Setup";

        begin
            CompInfoRec.Get();
            if (CompInfoRec."Enable for Company MM" = true) then
                if SalesRecSetup.Get() then begin
                    SalesInvoiceHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition";
                    SalesInvoiceHeader.Notes := SalesRecSetup.Notes;
                    SalesInvoiceHeader."Additional Requirement" := SalesRecSetup."Additional Requirement";
                    If SalesInvoiceHeader."Dry Mix Item" = true then begin
                        SalesInvoiceHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition DryMixItem";
                        SalesInvoiceHeader.Notes := SalesRecSetup."Notes for DryMix Item";
                        SalesInvoiceHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;
                    If SalesInvoiceHeader."Cash Customer" = true then begin
                        SalesInvoiceHeader."Terms & Conditions" := SalesRecSetup."Terms & Condition CashCustomer";
                        SalesInvoiceHeader.Notes := SalesRecSetup."Notes for Cash Customer";
                        SalesInvoiceHeader."Additional Requirement" := SalesRecSetup."Additional Requirem DryMixItem";
                    end;


                end;


        end;
        */
    //Above 3 events mergered in main extension on //ALUV-8-DP31Dec2025---end  merging of extension code in main branch


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterInsertToSalesLine', '', true, true)]
    local procedure OnAfterInsertToSalesLine(var ToSalesLine: Record "Sales Line"; FromSalesLine: Record "Sales Line"; RecalculateLines: Boolean; DocLineNo: Integer; FromSalesDocType: Enum "Sales Document Type From"; FromSalesHeader: Record "Sales Header"; var NextLineNo: Integer; var ToSalesHeader: Record "Sales Header")
    begin

        ToSalesLine."Length mm" := FromSalesLine."Length mm";
        ToSalesLine."Width mm" := FromSalesLine."Width mm";
        ToSalesLine."Height mm" := FromSalesLine."Height mm";
        ToSalesLine."Reel Size mm" := FromSalesLine."Reel Size mm";
        ToSalesLine.Flute := FromSalesLine.Flute;
        ToSalesLine."Layer 1" := FromSalesLine."Layer 1";
        ToSalesLine."Layer 2" := FromSalesLine."Layer 2";
        ToSalesLine."Layer 3" := FromSalesLine."Layer 3";
        ToSalesLine."Layer 4" := FromSalesLine."Layer 4";
        ToSalesLine."Layer 5" := FromSalesLine."Layer 5";
        ToSalesLine."Layer 6" := FromSalesLine."Layer 6";
        ToSalesLine."Layer 7" := FromSalesLine."Layer 7";
        ToSalesLine.UPS := FromSalesLine.UPS;
        ToSalesLine."Sheet Length mm" := FromSalesLine."Sheet Length mm";
        ToSalesLine."Sheet Width mm" := FromSalesLine."Sheet Width mm";
        ToSalesLine."Total GSM" := FromSalesLine."Total GSM";
        ToSalesLine."Board Weight (Gross Weight kg)" := FromSalesLine."Board Weight (Gross Weight kg)";
        ToSalesLine."Board Weight Kg (Wastage)" := FromSalesLine."Board Weight Kg (Wastage)";
        ToSalesLine."Board Weight(Net Weight PerKg)" := FromSalesLine."Board Weight(Net Weight PerKg)";
        ToSalesLine."Total Weight (Gross Weight kg)" := FromSalesLine."Total Weight (Gross Weight kg)";
        ToSalesLine."Total Weight kg (Wastage)" := FromSalesLine."Total Weight kg (Wastage)";
        ToSalesLine."Total Weight(Net Weight PerKg)" := FromSalesLine."Total Weight(Net Weight PerKg)";
        ToSalesLine."Ply Type" := FromSalesLine."Ply Type";
        ToSalesLine."Carton Type" := FromSalesLine."Carton Type";
        ToSalesLine."GSM Breakup" := FromSalesLine."GSM Breakup";
        ToSalesLine."Type of Color" := FromSalesLine."Type of Color";
        ToSalesLine."Type of Print" := FromSalesLine."Type of Print";
        ToSalesLine."Print Color" := FromSalesLine."Print Color";
        ToSalesLine.Modify();

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Production Journal Mgt", 'OnAfterInsertOutputJnlLine', '', true, true)]
    //local procedure OnBeforeInsertOutputJnlLine(var ItemJournalLine: Record "Item Journal Line"; ProdOrderRtngLine: Record "Prod. Order Routing Line"; ProdOrderLine: Record "Prod. Order Line")
    local procedure OnAfterInsertOutputJnlLine(var ItemJournalLine: Record "Item Journal Line")

    var
        ItemJournalLinetemp: Record "Temp Production Journal";
    begin
        ItemJournalLinetemp.Reset;
        ItemJournalLinetemp.SetRange("template Name", ItemJournalLine."Journal Template Name");
        ItemJournalLinetemp.SetRange("Document No.", ItemJournalLine."Document No.");
        ItemJournalLinetemp.SetRange("Line No.", ItemJournalLine."Line No.");
        ItemJournalLinetemp.SetRange("Work Center No.", ItemJournalLine."Work Center No.");
        If ItemJournalLinetemp.FindSet() then begin
            repeat
                ItemJournalLine."Start Time" := ItemJournalLinetemp."Start Time";
                ItemJournalLine."End Time" := ItemJournalLinetemp."End Time";
                ItemJournalLine."Total Worked Time" := ItemJournalLinetemp."Total Worked Time";
                ItemJournalLine."Total RunTime in minutes" := ItemJournalLinetemp."Total RunTime in minutes";
                ItemJournalLine."Prod QC Check" := ItemJournalLinetemp."Prod QC Check";
                ItemJournalLine."Down Time" := ItemJournalLinetemp."Down Time";
                ItemJournalLine."Run Time" := ItemJournalLinetemp."Total RunTime in minutes";
                ItemJournalLine."Estimate Quantity" := ItemJournalLine.Quantity;
                ItemJournalLine."Setup Time Calculation" := ItemJournalLinetemp."Setup Time Calculation";
                ItemJournalLine.Modify(); //ALUV- 7-DP-21Jan2026
            until ItemJournalLinetemp.next() = 0;
        end;
    end;
}
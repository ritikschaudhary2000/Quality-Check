page 50160 "QC Check"
{

    Caption = 'QC Check';
    PageType = List;
    SourceTable = 50160;
    UsageCategory = Lists;
    Editable = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Quality No."; Rec."Quality No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Caption = 'Line No';
                    Visible = false;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field("Purchase Document No."; Rec."Purchase Document No.")
                {
                    ApplicationArea = All;
                    Caption = 'PO No.';
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }

                field("Material Source"; Rec."Material Source")
                {
                    ApplicationArea = All;
                }
                field("Supplier Name"; Rec."Supplier Name")
                {
                    ApplicationArea = All;
                }
                field("Vechile Number"; Rec."Vechile Number")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field("Grading Size"; Rec."Grading Size")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field("Free From Clay Lumps"; Rec."Free From Clay Lumps")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field(Color; Rec.Color)
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field(Signature; Rec.Signature)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Issue Date"; Rec."Issue Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Review Date"; Rec."Review Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("vendor Invoice No."; Rec."vendor Invoice No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForMM;
                }
                field("Packing condition"; Rec."Packing condition")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field(Labeling; Rec.Labeling)
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Visual appearance"; Rec."Visual appearance")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Physical count / Weighment"; Rec."Physical count / Weighment")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Handling condition"; Rec."Handling condition")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("Posted receipt No."; Rec."Posted receipt No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("Vendor LPO No."; Rec."Vendor LPO No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("Internal LPO No."; Rec."Internal LPO No.")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP;

                }
                field("QC Check"; Rec."QC Check")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP OR CheckForMM;

                }
                field("QC Status"; Rec."QC Status")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        PH: Record "Purchase Header";
                        PL: Record "Purchase Line";
                    begin
                        Rec.TestField("QC Check");

                        PH.Reset();
                        iF PH.Get(Rec."Purchase Document No.") then begin
                            PL.Reset();
                            If PL.Get(PH."Document Type", PH."No.") then begin
                                If Rec."QC Check" = true then begin
                                    If (Rec."QC Status" = Rec."QC Status"::Approve) then begin
                                        Rec."QC Done for Purchase" := true;
                                        PL."QC Check" := true;
                                        PL."QC Reject" := false;
                                        PL.Modify();
                                    end else begin
                                        If (Rec."QC Status" = Rec."QC Status"::Reject) then begin
                                            Rec."QC Done for Purchase" := true;
                                            PL."QC Reject" := true;
                                            PL."QC Check" := false;
                                            PL.Modify();
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;

                }
                field("Rejection Reason"; Rec."Rejection Reason")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP OR CheckForMM;

                }
                field("QC Done for Purchase"; Rec."QC Done for Purchase")
                {
                    ApplicationArea = All;
                    Visible = CheckForDP OR CheckForEP OR CheckForMM;
                    Editable = false;

                }




            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"QC Check "),
                "No." = field(Keyfactbox);
            }
        }
    }
    trigger OnAfterGetRecord()

    var
        myInt: Integer;
    begin
        If Rec."Quality No." <> 0 then begin
            Rec.Keyfactbox := Format(Rec."Quality No.");
            Rec.Modify();
        end;

    end;

    trigger OnAfterGetCurrRecord()
    var

    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);
        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";
        CheckForEP := RecComInfo."Enable for Company EP";
        CheckForDP := RecComInfo."Enable for Company DPILLC";


    end;

    trigger OnOpenPage()
    begin
        Clear(CheckForMM);
        Clear(CheckForDP);
        Clear(CheckForEP);

        if RecComInfo.Get() then;
        CheckForMM := RecComInfo."Enable for Company MM";


        CheckForEP := RecComInfo."Enable for Company EP";


        CheckForDP := RecComInfo."Enable for Company DPILLC";



    end;

    var
        QCchk: Page 50;
        RecComInfo: Record "Company Information";
        CheckForMM: Boolean;
        CheckForEP: Boolean;
        CheckForDP: Boolean;




}

report 50160 QC_Report
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = QC_Check;

    dataset
    {
        dataitem("QC Check Posted Detail"; "QC Check Posted Detail")
        {
            column(comp_info_Picture; comp_info.Picture)
            {

            }
            column(Serial_No; Serial_No)
            {

            }
            column(Date; Date)
            {

            }
            column(Time; Time)
            {

            }
            column(Material_Source; "Material Source")
            {

            }
            column(Supplier_Name; "Supplier Name")
            {

            }
            column(Vechile_Number; "Vechile Number")
            {

            }
            column(Grading_Size; "Grading Size")
            {

            }
            column(Free_From_Clay_Lumps; "Free From Clay Lumps")
            {

            }
            column(Color; Color)
            {

            }
            column(Signature; Signature)
            {

            }
            column(Issue_Date; Issue_Date)
            {

            }
            column(Rev_Date; Rev_Date)
            {

            }
            column(Document_No; Document_No)
            {

            }
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                comp_info.Get();
                comp_info.CalcFields(Picture);
                Serial_No += 1;
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(Document_No; Document_No)
                    {
                        ApplicationArea = all;
                        Caption = 'Document No.';
                    }
                    field(Issue_Date; Issue_Date)
                    {
                        ApplicationArea = all;
                        Caption = 'Issue Date';
                    }
                    field(Rev_Date; Rev_Date)
                    {
                        ApplicationArea = all;
                        Caption = 'Rev. Date';
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {

            }
        }
    }

    rendering
    {
        layout(QC_Check)
        {
            Type = RDLC;
            LayoutFile = './Layouts/QC_Checked.rdl';
        }
    }

    var
        comp_info: Record "Company Information";
        myInt: Integer;
        Document_No: Text;
        Issue_Date, Rev_Date : Date;
        Serial_No: Integer;

}
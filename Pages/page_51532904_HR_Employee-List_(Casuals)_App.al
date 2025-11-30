#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532904 "HR Employee-List (Casuals) App"
{
    CardPageID = "HR Employees Factbox";
    Editable = false;
    PageType = List;
    SourceTable = "HR Employees";
    SourceTableView = sorting("No.")
                      order(ascending)
                      where("Contract Type" = filter('5'),
                            Status = filter(Active));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ApplicationArea = All;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                }
                field(Office; Rec.Office)
                {
                    ApplicationArea = All;
                }
                field("Cellular Phone Number"; Rec."Cellular Phone Number")
                {
                    ApplicationArea = All;
                }
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import Notches")
            {
                ApplicationArea = All;
                Caption = 'Import Notches';
                //MISSING  RunObject = XMLport UnknownXMLport50051;
            }
            action("Import Notch Transactions")
            {
                ApplicationArea = All;
                Caption = 'Import Notch Transactions';
                //MISSING  RunObject = XMLport UnknownXMLport50061;
            }
            action("Import Payroll Variations")
            {
                ApplicationArea = All;
                Caption = 'Import Payroll Variations';
                RunObject = XMLport "Checkoff Buffer";
            }
            action("Import Employee Trans")
            {
                ApplicationArea = All;
                Caption = 'Import Employee Trans';
                //MISSING RunObject = XMLport UnknownXMLport50060;
            }
            action(Abscence)
            {
                ApplicationArea = All;
                Caption = 'Abscence';
                Image = Absence;
                Promoted = true;
                RunObject = Page "Employee Absences";
                RunPageLink = "Employee No." = field("No.");
                Visible = false;
            }
            action(Lateness)
            {
                ApplicationArea = All;
                Caption = 'Lateness';
                Image = AbsenceCalendar;
                Promoted = true;
                RunObject = Page prLatenessLedger;
                RunPageLink = "Employee Code" = field("No.");
                Visible = false;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        DepName := '';
        DValues.Reset;
        DValues.SetRange(DValues.Code, Rec."Department Code");
        if DValues.Find('-') then
            DepName := DValues.Name;

        BankName := '';
        Banks.Reset;
        Banks.SetRange(Banks."Branch Code", Rec."Main Bank");
        Banks.SetRange(Banks."Branch Name", Rec."Branch Bank");
        if Banks.Find('-') then
            BankName := Banks."Bank Name";
    end;

    trigger OnOpenPage()
    begin
        if (DepCode <> '') then
            Rec.SetFilter(Rec."Department Code", ' = %1', DepCode);
        if (OfficeCode <> '') then
            Rec.SetFilter(Rec.Office, ' = %1', OfficeCode);
    end;

    var
        Mail: Codeunit Mail;
        PictureExists: Boolean;
        DepCode: Code[10];
        OfficeCode: Code[10];
        DepName: Text[100];
        BankName: Text[200];
        DValues: Record "Dimension Value";
        Banks: Record "PR Bank Branches";


    procedure SetNewFilter(var DepartmentCode: Code[10]; var "Office Code": Code[10])
    begin
        DepCode := DepartmentCode;
        OfficeCode := "Office Code";
    end;
}


#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532887 "HR Overtime Card"
{
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Convert';
    SourceTable = "HR Overtime Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Application Code"; Rec."Application Code")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Weekend Hours"; Rec."Weekend Hours")
                {
                    ApplicationArea = All;
                }
                field("Holiday Hours"; Rec."Holiday Hours")
                {
                    ApplicationArea = All;
                }
                field("Extra Hours"; Rec."Extra Hours")
                {
                    ApplicationArea = All;
                }
                field("Total Overtime Hours"; Rec."Total Overtime Hours")
                {
                    ApplicationArea = All;
                }
                field("Convert To?"; Rec."Convert To?")
                {
                    ApplicationArea = All;
                }
                field(Converted; Rec.Converted)
                {
                    ApplicationArea = All;
                }
                field("Posted to Payroll"; Rec."Posted to Payroll")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            group(Control1000000017)
            {
                part(Control1000000004; "HR Overtime Lines")
                {
                    SubPageLink = "Application Code" = field("Application Code");
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Convert)
            {
                ApplicationArea = All;
                Image = ProjectExpense;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    //TESTFIELD(Status,Status::Approved);

                    if Confirm('Do you want to convert this Overtime?', true) = false then exit;

                    if Rec.Converted = true then
                        Message(Txt001);

                    if Rec."Convert To?" = Rec."convert to?"::" " then
                        Message(Txt002);

                    if Rec."Convert To?" = Rec."convert to?"::"Convert to Leave" then begin

                        Message(Txt003);
                        Rec.Converted := true;
                    end;


                    if Rec."Convert To?" = Rec."convert to?"::"Convert to Pay" then begin

                        Message(Txt004);
                        Rec.Converted := true;
                    end;
                end;
            }
            action("Overtime Report")
            {
                ApplicationArea = All;
                Image = PrintReport;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Overtime.Reset;
                    Overtime.SetRange(Overtime."Application Code", Rec."Application Code");
                    if Overtime.Find('-') then
                        Report.Run(Report::"HR Overtime Report", true, true, Overtime);
                end;
            }
        }
    }

    var
        HRSetup: Record "HR Setup";
        Txt001: label 'This overtime has already been converted';
        Txt002: label 'Kindly select what you want to convert to';
        Txt003: label 'Overtime succesfully converted to Leave';
        Txt004: label 'Overtime succesfully converted to Pay';
        Overtime: Record "HR Overtime Header";
}


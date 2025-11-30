#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532351 "Checkoff Advice Header"
{
    PageType = Card;
    SourceTable = "Checkoff Advice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Employer Name"; Rec."Employer Name")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field(Period; Rec.Period)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Issue Cut OFF Date"; Rec."Loan Issue Cut OFF Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Interest Cut OFF Date"; Rec."Loan Interest Cut OFF Date")
                {
                    ApplicationArea = All;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control10; "Checkoff Advice")
            {
                Editable = EditBuff;
                SubPageLink = "Advice Header No." = field("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Export New Loans")
            {
                ApplicationArea = All;
                Image = Export;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    CheckoffAdviceHeader.Reset;
                    CheckoffAdviceHeader.SetRange(CheckoffAdviceHeader."No.", Rec."No.");
                    if CheckoffAdviceHeader.Find('-') then
                        Xmlport.Run(39004243, true, true, CheckoffAdviceHeader);
                end;
            }
            action("Generate Advice")
            {
                ApplicationArea = All;
                Image = CreateLinesFromJob;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Loan Interest Cut OFF Date");
                    Rec.TestField(Rec."Loan Issue Cut OFF Date");
                    if Rec.Processed = false then begin
                        PeriodicActivities.MonthlyCheckoffAdvice(Rec)

                    end else
                        Error(Txt0001);

                    Message(Txt0002);
                end;
            }
            action("Mark as Processed")
            {
                ApplicationArea = All;
                Image = AlternativeAddress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    PeriodicActivities.ProcessAdvice(Rec);
                end;
            }
            action("Checkoff Advice - Loans")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.Reset;
                    Rec.SetFilter(Rec."No.", Rec."No.");
                    Report.Run(39004282, true, true, Rec);
                    Rec.Reset;
                end;
            }
            action("Checkoff Advice - Cummulative")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.Reset;
                    Rec.SetFilter(Rec."No.", Rec."No.");
                    Report.Run(39004276, true, true, Rec);
                    Rec.Reset;
                end;
            }
            action("Checkoff Advice - Government")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.Reset;
                    Rec.SetFilter(Rec."No.", Rec."No.");
                    Report.Run(39004277, true, true, Rec);
                    Rec.Reset;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        if Rec.Processed = true then
            CurrPage.Editable := false;
    end;

    var
        PeriodicActivities: Codeunit "Periodic Activities";
        CheckoffAdviceHeader: Record "Checkoff Advice Header";
        EditBuff: Boolean;
        Txt0001: label 'Advice already processed';
        Txt0002: label 'Advice Generated Successfully';
}


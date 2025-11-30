#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532149 "Salary Notches"
{
    PageType = List;
    SourceTable = "Salary Notch";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Salary Notch"; Rec."Salary Notch")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Salary Amount"; Rec."Salary Amount")
                {
                    ApplicationArea = All;
                }
                field("Annual Salary Amount"; Rec."Annual Salary Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Notch)
            {
                Caption = 'Notch';
                action(Transactions)
                {
                    ApplicationArea = All;
                    Caption = 'Transactions';
                    Image = Trace;
                    Promoted = true;
                    RunObject = Page "Salary Step/Notch Transactions";
                    RunPageLink = "Salary Grade" = field("Salary Grade"),
                                  "Salary Step/Notch" = field("Salary Notch");
                }
                separator(Action1102755015)
                {
                }
                action("Update All Employees Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Update All Employees Transactions';
                    Image = UpdateDescription;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Confirm('Are you sure you want to update all employees in this salary step/notch with the changes?', false) = false then
                            exit;

                        Employee.Reset;
                        Employee.SetRange(Employee."Salary Grade", Rec."Salary Grade");
                        Employee.SetRange(Employee."Salary Notch/Step", Rec."Salary Notch");
                        if Employee.Find('-') then begin
                            repeat
                                Employee.Validate(Employee."Salary Notch/Step");
                                Employee.Modify;

                            until Employee.Next = 0;
                        end;

                        Message('Update completed successfully.');
                    end;
                }
            }
        }
    }

    var
        Employee: Record "HR Employees";
}


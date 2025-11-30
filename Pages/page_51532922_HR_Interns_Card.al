#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532922 "HR Interns Card"
{
    PageType = Card;
    SourceTable = "HR Interns";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = All;
                }
                field(Sex; Rec.Sex)
                {
                    ApplicationArea = All;
                }
                field(Ethnicity; Rec.Ethnicity)
                {
                    ApplicationArea = All;
                }
                field(Institution; Rec.Institution)
                {
                    ApplicationArea = All;
                }
                field("Monthly Stipend"; Rec."Monthly Stipend")
                {
                    ApplicationArea = All;
                }
                group(Control25)
                {
                    grid(Control24)
                    {
                        GridLayout = Rows;
                        group(Control23)
                        {
                            field("Course Undertaken"; Rec."Course Undertaken")
                            {
                                ApplicationArea = All;
                            }
                            field(Specialization; Rec.Specialization)
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                }
                group(Control21)
                {
                    grid("Posted to")
                    {
                        Caption = 'Posted to';
                        GridLayout = Rows;
                        group(Control13)
                        {
                            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                            {
                                ApplicationArea = All;
                            }
                            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                    group(Control19)
                    {
                        grid("Posted Period")
                        {
                            Caption = 'Posted Period';
                            GridLayout = Rows;
                            group(Control17)
                            {
                                field("Posted Quarter"; Rec."Posted Quarter")
                                {
                                    ApplicationArea = All;
                                }
                                field("Period Start"; Rec."Period Start")
                                {
                                    ApplicationArea = All;
                                }
                                field("Period End"; Rec."Period End")
                                {
                                    ApplicationArea = All;
                                }
                                field("Posting Status"; Rec."Posting Status")
                                {
                                    ApplicationArea = All;
                                    StyleExpr = StyleText;
                                }
                            }
                        }
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control16; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        StyleText := HRCodeunit.fn_SetStyle(Format(Rec."Posting Status"));
    end;

    var
        StyleText: Text;
        HRCodeunit: Codeunit "HR Codeunits";
}


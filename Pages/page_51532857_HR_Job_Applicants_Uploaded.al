#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532857 "HR Job Applicants Uploaded"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    Description = 'HR Job Applicants Qualified Card';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HR Job Applications";
    SourceTableView = where(Uploaded = const(true));
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Job Application No."; Rec."Job Application No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Qualified; Rec.Qualified)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field(Age; Rec.Age)
                {
                    ApplicationArea = All;
                }
                field("Date Applied"; Rec."Date Applied")
                {
                    ApplicationArea = All;
                }
                field("Job Applied for Description"; Rec."Job Applied for Description")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}


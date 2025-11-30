#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532024 "HR Job Applications Factbox"
{
    PageType = ListPart;
    SourceTable = "HR Job Applications";

    layout
    {
        area(content)
        {
            field(GeneralInfo; GeneralInfo)
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = true;
            }
            field("Job Application No."; Rec."Job Application No.")
            {
                ApplicationArea = All;
            }
            field("Date Applied"; Rec."Date Applied")
            {
                ApplicationArea = All;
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
            field(Qualified; Rec.Qualified)
            {
                ApplicationArea = All;
            }
            field("Interview Invitation Sent"; Rec."Interview Invitation Sent")
            {
                ApplicationArea = All;
            }
            field("ID Number"; Rec."ID Number")
            {
                ApplicationArea = All;
            }
            field(PersonalInfo; PersonalInfo)
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = true;
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = All;
            }
            field(Age; Rec.Age)
            {
                ApplicationArea = All;
            }
            field("Marital Status"; Rec."Marital Status")
            {
                ApplicationArea = All;
            }
            field(CommunicationInfo; CommunicationInfo)
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = true;
            }
            field("Cell Phone Number"; Rec."Cell Phone Number")
            {
                ApplicationArea = All;
                //TODO ExtendedDatatype = PhoneNo;
            }
            field("E-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
                ExtendedDatatype = EMail;
            }
            field("Work Phone Number"; Rec."Work Phone Number")
            {
                ApplicationArea = All;
                //TODO  ExtendedDatatype = PhoneNo;
            }
        }
    }

    actions
    {
    }

    var
        GeneralInfo: label 'General Applicant Information';
        PersonalInfo: label 'Personal Infomation';
        CommunicationInfo: label 'Communication Information';
}


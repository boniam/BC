#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532360 pageextension70000232 extends "Account Manager Activities"
{
    layout
    {
        modify("Overdue Sales Documents")
        {

            //Unsupported feature: Property Modification (SourceExpr) on ""Overdue Sales Documents"(Control 7)".


            //Unsupported feature: Property Modification (Name) on ""Overdue Sales Documents"(Control 7)".

            Caption = 'Approved Payment Vouchers';
        }
        modify("Document Approvals")
        {
            Caption = 'Pending Retirements';

            //Unsupported feature: Property Modification (Name) on ""Document Approvals"(Control 19)".

        }

        //Unsupported feature: Property Modification (SourceExpr) on ""SOs Pending Approval"(Control 20)".


        //Unsupported feature: Property Modification (Name) on ""SOs Pending Approval"(Control 20)".


        //Unsupported feature: Property Insertion (Image) on ""SOs Pending Approval"(Control 20)".

        modify("Incoming Documents")
        {
            Caption = 'My Documents';

            //Unsupported feature: Property Modification (Name) on ""Incoming Documents"(Control 2)".

        }

        //Unsupported feature: Property Insertion (Visible) on ""New Incoming Documents"(Control 8)".


        //Unsupported feature: Property Insertion (Visible) on ""Approved Incoming Documents"(Control 10)".


        //Unsupported feature: Property Insertion (Visible) on ""OCR Completed"(Control 13)".


        //Unsupported feature: Property Deletion (DrillDownPageID) on ""Overdue Sales Documents"(Control 7)".

        modify("POs Pending Approval")
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (DrillDownPageID) on ""SOs Pending Approval"(Control 20)".

        addafter("Overdue Sales Documents")
        {
            field("Petty Cash Vouchers"; rec."Petty Cash Vouchers")
            {
                ApplicationArea = All;
                Caption = 'Approved Petty Cash Vouchers';
            }
            field("Staff Advance"; rec."Staff Advance")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Advance';
            }
            field("Staff Claims"; rec."Staff Claims")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Claims';
                Editable = false;
            }
        }
        addfirst("Document Approvals")
        {
            field("Staff Advance Surrender"; rec."Staff Advance Surrender")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Advance Surrender';
            }
            field("Imprest Surrender"; rec."Imprest Surrender")
            {
                ApplicationArea = All;
                Caption = 'Approved Travel Surrender';
            }
        }
        addafter("OCR Completed")
        {
            // field("Requests to Approve"; rec."Requests to Approve")
            // {
            //     ApplicationArea = All;
            // }
            field("My Staff Advance"; rec."My Staff Advance")
            {
                ApplicationArea = All;
                Caption = 'My Approved Staff Advance';
            }
            field("My Staff Claims"; rec."My Staff Claims")
            {
                ApplicationArea = All;
                Caption = 'My Approved Staff Claims';
            }
            cuegroup("Sacco Operations")
            {
                Caption = 'Sacco Operations';
                field("Pending Partial Disbursements"; rec."Pending Partial Disbursements")
                {
                    ApplicationArea = All;
                }
                // field("Pending Loan Applications"; "Pending Loan Applications")
                // {
                //     ApplicationArea = All;
                // }
                field("Pending Loan Posting"; rec."Pending Loan Posting")
                {
                    ApplicationArea = All;
                }
                field("Pending Member Applications"; rec."Pending Member Applications")
                {
                    ApplicationArea = All;
                }
                field("Pending Loan Batches"; rec."Pending Loan Batches")
                {
                    ApplicationArea = All;
                }
                field("Posted Loans"; rec."Posted Loans")
                {
                    ApplicationArea = All;
                    Image = "none";
                }
                field("Total Members"; rec."Total Members")
                {
                    ApplicationArea = All;
                    Image = "None";
                }
            }
        }
    }

}
// Codeunit "OCR - Receive from Service"Codeunit ""

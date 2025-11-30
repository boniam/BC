#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532036 "Modify Loans Issue"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Loans Issue.rdlc';

    dataset
    {
        dataitem(Loans; Loans)
        {
            RequestFilterFields = "Loan No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*Loans."Member No.":= MemNo;
                Loans.VALIDATE("Member No.");
                Loans."Loan Product Type":= LoanType;
                Loans.VALIDATE("Loan Product Type");
                Loans."Approval Date":= ApprovalDate;*/
                Loans."Application Date" := ApprovalDate;
                Loans."Disbursement Date" := ApprovalDate;
                Loans."Requested Amount" := ApprovedAmount;
                Loans.Validate("Application Date");
                /*Loans."Amount To Disburse":= ApprovedAmount;
                Loans.VALIDATE("Requested Amount");
                Loans.Posted:= TRUE;
                Loans.Status:= Loans.Status::Approved;
                Loans.VALIDATE("Amount To Disburse");*/
                Loans.Modify;

            end;

            trigger OnPreDataItem()
            begin
                //Loans.TESTFIELD("Loan No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(MemNo; MemNo)
                {
                    ApplicationArea = All;
                    Caption = 'MemNo';
                }
                field(LoanType; LoanType)
                {
                    ApplicationArea = All;
                    Caption = 'Loan Type';
                }
                field(ApprovedAmount; ApprovedAmount)
                {
                    ApplicationArea = All;
                    Caption = 'Approved Amount';
                }
                field(ApprovalDate; ApprovalDate)
                {
                    ApplicationArea = All;
                    Caption = 'ApprovalDate';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LoanType: Code[10];
        ApprovedAmount: Decimal;
        RepayAmt: Decimal;
        ApprovalDate: Date;
        MemNo: Code[20];
}

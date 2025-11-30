#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532004 "Online Loan Application"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Online Loans Application New";
    SourceTableView = where(submitted = filter(true));

    layout
    {
        area(content)
        {
            group("Member Details")
            {
                field("BOSA No"; Rec."BOSA No")
                {
                    ApplicationArea = All;
                }
                field("Member Names"; Rec."Member Names")
                {
                    ApplicationArea = All;
                }
                field(Telephone; Rec.Telephone)
                {
                    ApplicationArea = All;
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = All;
                }
            }
            group("Loan Details")
            {
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Loan Amount"; Rec."Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Repayment Period"; Rec."Repayment Period")
                {
                    ApplicationArea = All;
                }
                field(Approved; Rec.Approved)
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
            }
            group("Salary Details")
            {
                field("Basic Pay"; Rec."Basic Pay")
                {
                    ApplicationArea = All;
                }
                field("Total Allowances"; Rec."Total Allowances")
                {
                    ApplicationArea = All;
                }
                field(TotalDeduction; Rec.TotalDeduction)
                {
                    ApplicationArea = All;
                }
            }
            group("Guarantors  Details")
            {
                part(Control19; "Online Loan Guarantors")
                {
                    SubPageLink = "Loan Application No" = field("Application No");
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(ActionGroup22)
            {
                action(Action1)
                {
                    ApplicationArea = All;
                    Caption = '&Send To Loans';
                    Image = Approve;
                    Promoted = true;

                    trigger OnAction()
                    var
                        LoansApplicationNo: Code[20];
                        NewBosaLoanRecordID: RecordID;
                        NewSequenceNo: Integer;
                    begin
                        if Confirm('Are you sure you want to send this loan for Appraisal?') then begin
                            //check if credit account exists
                            ProductFactory.Get(Rec."Loan Type");
                            MemberCard.Get(Rec."Membership No");
                            AcctNo := ProductFactory."Account No. Prefix" + Rec."Membership No" + ProductFactory."Account No. Suffix";

                            if CreditAccounts.Get(AcctNo) = false then
                                LoanProcessing."CreateLoan Account"(MemberCard."No.", Rec."Loan Type");

                            OnlineLoanApplication.Reset;

                            LoansTable.Init;

                            /*MembNoSeries.GET;
                            MembNoSeries.TESTFIELD(MembNoSeries."Loan Nos.");
                            NoSeriesMgt.InitSeries(MembNoSeries."Loan Nos.",'LN',0D,LoansTable."Loan No.",LoansTable."No. Series");*/

                            LoansTable."Application Date" := Today;
                            LoansTable.Validate("Application Date");
                            LoansTable."Member No." := Rec."Membership No";
                            LoansTable."Staff No" := MemberCard."Payroll/Staff No./Farm No.";
                            // LoansTable."Disbursement Account No" :='';
                            LoansTable.Validate("Member No.");
                            LoansTable."Loan Product Type" := Rec."Loan Type";
                            //get loan type

                            //NewLoans.VALIDATE(NewLoans."Loan Product Type");
                            if ProductFactory.Get(LoansTable."Loan Product Type") then begin
                                LoansTable."Loan Product Type Name" := ProductFactory."Product Description";
                                LoansTable."Grace Period" := ProductFactory."Grace Period - Interest";
                                LoansTable.Interest := ProductFactory."Interest Rate (Min.)";
                                LoansTable."Grace Period" := ProductFactory."Grace Period - Interest";
                                LoansTable."Interest Calculation Method" := ProductFactory."Interest Calculation Method";
                                LoansTable."Loan Span" := ProductFactory."Loan Span";
                                LoansTable.Installments := ProductFactory."Ordinary Default Intallments";
                                LoansTable."Compute Interest Due on Postin" := ProductFactory."Compute Interest Due on Postin";
                                LoansTable."Repayment Frequency" := ProductFactory."Repayment Frequency";
                                LoansTable."Recovery Mode" := ProductFactory."Repay Mode";
                                LoansTable."Appraisal Parameter Type" := ProductFactory."Appraisal Parameter Type";
                            end;

                            //LoansTable.VALIDATE("Loan Product Type");
                            LoansTable.Installments := Rec."Repayment Period";
                            //LoansTable.VALIDATE(Installments);
                            LoansTable."Requested Amount" := Rec."Loan Amount";
                            //LoansTable.VALIDATE("Requested Amount");

                            LoansTable."Member Name" := Rec."Member Names";
                            LoansTable.Status := LoansTable.Status::Open;
                            LoansTable.Validate(Status);

                            LoansTable."Staff No" := Rec."Employment No";
                            LoansTable.Validate("Staff No");

                            LoansTable."Sent Online" := true;

                            //assign variable to currently generated Loans Application number

                            LoansTable.Insert(true);

                            LoansApplicationNo := LoansTable."Loan No.";
                            //salary details
                            AppraisalSalaryDetails.Reset;
                            AppraisalSalaryDetails."Loan No" := LoansTable."Loan No.";
                            AppraisalSalaryDetails."Client Code" := LoansTable."Member No.";
                            AppraisalSalaryDetails.Code := 'BASIC';
                            AppraisalSalaryDetails.Description := 'Basic';
                            AppraisalSalaryDetails.Type := AppraisalSalaryDetails.Type::Basic;
                            AppraisalSalaryDetails.Amount := Rec."Basic Pay";
                            AppraisalSalaryDetails.Insert;

                            AppraisalSalaryDetails.Reset;
                            AppraisalSalaryDetails."Loan No" := LoansTable."Loan No.";
                            AppraisalSalaryDetails."Client Code" := LoansTable."Member No.";
                            AppraisalSalaryDetails.Code := 'ALLOWANCES';
                            AppraisalSalaryDetails.Description := 'Allowances';
                            AppraisalSalaryDetails.Type := AppraisalSalaryDetails.Type::"Other Allowances";
                            AppraisalSalaryDetails.Amount := Rec."Total Allowances";
                            AppraisalSalaryDetails.Insert;

                            AppraisalSalaryDetails.Reset;
                            AppraisalSalaryDetails."Loan No" := LoansTable."Loan No.";
                            AppraisalSalaryDetails."Client Code" := LoansTable."Member No.";
                            AppraisalSalaryDetails.Code := 'DEDUCTIONS';
                            AppraisalSalaryDetails.Description := 'Deductions';
                            AppraisalSalaryDetails.Type := AppraisalSalaryDetails.Type::Deductions;
                            AppraisalSalaryDetails.Amount := Rec.TotalDeduction;
                            AppraisalSalaryDetails.Insert;


                            //assign this record ID to new document entry in 'Record Link' table
                            RecordLink.Reset;
                            RecordLinkExisting.Reset;

                            RecordLinkExisting.SetRange(RecordLinkExisting."Link ID", Rec."Application No");

                            if RecordLinkExisting.Find('-') then begin

                                begin

                                    repeat

                                        if RecordLink.FindLast then
                                            NewSequenceNo := RecordLink."Link ID" + 1
                                        else
                                            NewSequenceNo := 1;

                                        RecordLink."Link ID" := NewSequenceNo;
                                        RecordLink."Record ID" := NewBosaLoanRecordID;
                                        RecordLink.URL1 := RecordLinkExisting.URL1;
                                        //RecordLink."Doc Tracking Value" := DocTrackingValue;
                                        RecordLink.Description := RecordLinkExisting.Description;
                                        RecordLink."User ID" := UserId;
                                        RecordLink.Company := RecordLinkExisting.Company;
                                        RecordLink.Created := CurrentDatetime;
                                        //TODO RecordLink."Record ID" := LoansTable."Loan No.";

                                        RecordLink.Insert(true);


                                    until RecordLink.Next = 0;

                                end

                            end;


                            OnlineLoanGuarantors.Reset;
                            OnlineLoanGuarantors.SetRange(OnlineLoanGuarantors."Loan Application No", Rec."Application No");
                            OnlineLoanGuarantors.SetRange(OnlineLoanGuarantors.Approved, true);

                            if OnlineLoanGuarantors.Find('-') then begin
                                repeat
                                    MemberCard.Get(OnlineLoanGuarantors."Guarantor No.");
                                    LoansGuarantors.Reset;
                                    LoansGuarantors."Loan No" := LoansApplicationNo;
                                    LoansGuarantors."Member No" := OnlineLoanGuarantors."Guarantor No.";
                                    LoansGuarantors."Savings Account No./Member No." := OnlineLoanGuarantors."Guarantor No.";
                                    LoansGuarantors."Staff/Payroll No." := MemberCard."Payroll/Staff No./Farm No.";
                                    LoansGuarantors.Name := OnlineLoanGuarantors."Guarantor Names";
                                    LoansGuarantors."Amount Guaranteed" := OnlineLoanGuarantors."Guarantor Amount";
                                    //LoansGuarantors.lo := OnlineLoanApplication."Loan Amount";
                                    LoansGuarantors."ID No." := OnlineLoanGuarantors."Guarantor ID No";
                                    LoansGuarantors."Member Guaranteed" := OnlineLoanGuarantors."Applicant No";
                                    LoansGuarantors.Insert(true);

                                until OnlineLoanGuarantors.Next = 0;

                            end;


                            /*
                            //get basic pay
                              AppraisalSalaryDetails.RESET;
                              AppraisalSalaryDetails."Loan No" := LoansApplicationNo;
                              AppraisalSalaryDetails."Client Code" :=  LoansTable."Member No.";
                              AppraisalSalaryDetails.Code := 'BASIC';
                              AppraisalSalaryDetails.VALIDATE(Code);
                              AppraisalSalaryDetails.Amount := "Basic Pay";
                              AppraisalSalaryDetails.INSERT(TRUE);

                            //get total deductions
                              AppraisalSalaryDetails.RESET;
                              AppraisalSalaryDetails."Loan No" := LoansApplicationNo;
                              AppraisalSalaryDetails."Client Code" :=  LoansTable."Member No.";
                              AppraisalSalaryDetails.Code := 'DEDUCTIONS';
                              AppraisalSalaryDetails.VALIDATE(Code);
                              AppraisalSalaryDetails.Amount := TotalDeduction;
                              AppraisalSalaryDetails.INSERT(TRUE);

                            //get total allowances
                              AppraisalSalaryDetails.RESET;
                              AppraisalSalaryDetails."Loan No" := LoansApplicationNo;
                              AppraisalSalaryDetails."Client Code" :=  LoansTable."Member No.";
                              AppraisalSalaryDetails.Code := 'ALLOWANCES';
                              AppraisalSalaryDetails.VALIDATE(Code);
                              AppraisalSalaryDetails.Amount := TotalDeduction;
                              AppraisalSalaryDetails.INSERT(TRUE);

                            */


                            //check if top up
                            if Rec.topup = true then begin
                                //MESSAGE(topupref);
                                LoansTopup.Reset;
                                LoansTopup."Loan No." := LoansApplicationNo;
                                LoansTopup."Client Code" := LoansTable."Member No.";
                                LoansTopup."Loan Top Up" := Rec.topupref;
                                LoansTopup.Validate(LoansTopup."Loan Top Up");
                                // LoansTopup."Client Code" := LoansTable."Client Code";
                                //  LoansTopup."Loan Type" :=  "Loan Type";


                                LoansTopup.Insert(true);

                            end;

                            //end of top up
                            Message('Loan successfully generated as %1 under Loans and ready for appraisal process', LoansApplicationNo);

                            ///MESSAGE( LoansApplicationNo);

                            OnlineLoanApplication.SetRange(OnlineLoanApplication."Application No", Rec."Application No");
                            if OnlineLoanApplication.Find('-') then begin

                                OnlineLoanApplication.Posted := true;
                                OnlineLoanApplication."Posted By" := UserId;
                                OnlineLoanApplication."Posted Date" := CurrentDatetime;

                                OnlineLoanApplication."Loan No" := LoansApplicationNo;
                                OnlineLoanApplication.Modify;

                            end

                        end

                        else begin
                            Message('User cancellation');
                        end;

                    end;
                }
            }
            action("Loan[File]")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    DMS: Record EDMS;
                begin
                    DMS.Reset;
                    DMS.SetRange(DMS.Key, DMS.Key::"Online Loans");
                    if DMS.Find('-') then begin
                        Hyperlink(DMS."url path" + Format(Rec."Application No"));
                    end;
                end;
            }
        }
    }

    var
        OnlineLoanApplication: Record "Online Loans Application";
        OnlineLoanGuarantors: Record "Online Loan Guarantors";
        LoansTable: Record Loans;
        LoansGuarantors: Record "Loan Guarantors and Security";
        AppraisalSalaryDetails: Record "Appraisal Salary Details";
        LoansTopup: Record "Loans Top up";
        RecordLink: Record "Record Link";
        RecordLinkExisting: Record "Record Link";
        LoanProcessing: Codeunit "Loans Process";
        CreditAccounts: Record "Credit Accounts";
        ProductFactory: Record "Product Factory";
        MemberCard: Record Members;
        AcctNo: Code[80];
        MembNoSeries: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}


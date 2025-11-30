#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532048 "Loans - CRB"
{
    Direction = Export;
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            XmlName = 'Loans_CRB';
            tableelement(Loans;Loans)
            {
                XmlName = 'LoansCRB';
                textelement(Name)
                {
                }
                textelement(Locations)
                {
                }
                textelement(LocationsI)
                {
                }
                textelement(LocationsII)
                {
                }
                textelement(Title)
                {
                }
                textelement(DOB)
                {
                }
                fieldelement(MemberNo;Loans."Member No.")
                {
                }
                fieldelement(LoanNo;Loans."Loan No.")
                {
                }
                textelement(Genders)
                {
                }
                textelement(Nationality)
                {
                }
                textelement(Mstatus)
                {
                }
                textelement(PID)
                {
                }
                textelement(IDNUM)
                {
                }
                textelement(SSID)
                {
                }
                textelement(SIDNUM)
                {
                }
                textelement(LocationIII)
                {
                }
                textelement(LocationsIIII)
                {
                }
                textelement(Phone)
                {
                }
                textelement(PhoneI)
                {
                }
                textelement(PhoneII)
                {
                }
                textelement(PhoneIII)
                {
                }
                textelement(Address)
                {
                }
                textelement(PostCode)
                {
                }
                textelement(LocationsIIIII)
                {
                }
                textelement(LocationsIIIIII)
                {
                }
                textelement(Email)
                {
                }
                textelement(Employer)
                {
                }
                textelement(LocationsIIIIIII)
                {
                }
                textelement(LocationsIIIIIIII)
                {
                }
                textelement(LocationsIIIIIIIII)
                {
                }
                textelement(LocationsIIIIIIIIII)
                {
                }
                textelement(Lendername)
                {
                }
                textelement(LendernameI)
                {
                }
                textelement(BranchCodes)
                {
                }
                textelement(BranchCodesNA)
                {
                }
                textelement(Category)
                {
                }
                textelement(Loanproduct)
                {
                }
                fieldelement(LoanApplicationDate;Loans."Application Date")
                {
                }
                textelement(LoanLastPayDate)
                {
                }
                fieldelement(LoanApprovedAmount;Loans."Approved Amount")
                {
                }
                textelement(Currency)
                {
                }
                fieldelement(LoanOutstandingBalance;Loans."Outstanding Balance")
                {
                }
                fieldelement(LoanArrears;Loans."Outstanding Bills")
                {
                }
                textelement(LoanOverDueDate)
                {
                }
                textelement(LoanNoofDays)
                {
                }
                textelement(LoanNoofDaysDefaulter)
                {
                }
                textelement(Performings)
                {
                }
                textelement(Acctstatus)
                {
                }
                textelement(LoanLastPayDateI)
                {
                }
                textelement(LocationsIIIIIIIIIII)
                {
                }
                fieldelement(LoanInstallment;Loans.Installments)
                {
                }
                textelement(LoanRepaymentChange)
                {
                }
                textelement(LocationsIIIIIIIIIIII)
                {
                }
                textelement(RepaymentFrequency)
                {
                }
                fieldelement(LoanDisbursementDate;Loans."Disbursement Date")
                {
                }
                fieldelement(LoanRepayment;Loans.Repayment)
                {
                }
                textelement(LoanLastPayDateII)
                {
                }
                textelement(LastPaidAmount)
                {
                }
                textelement(Security)
                {
                }

                trigger OnAfterGetRecord()
                var
                    DOB: Date;
                    LastPaidAmount: Decimal;
                    LoanLastPayDate: Date;
                    LoanOverDueDate: Date;
                    LoanNoofDays: Integer;
                    LoanNoofDaysDefaulter: Integer;
                begin
                    //Loans.CALCFIELDS(Loans.Repayment);
                    
                    if Cust.Get(Loans."Member No.") then begin
                    Name:=Cust.Name;
                    DOB:=Cust."Date of Birth";
                    Nationality:='KE';
                    PID:='001';
                    SSID:='004';
                    CompanyInformation.Get();
                    Lendername:=CompanyInformation.Name;//'Stima Sacco Society Ltd';
                    IDNUM:=Cust."ID No.";
                    SIDNUM:=Cust."Payroll/Staff No./Farm No.";
                    Phone:=Cust."Mobile Phone No";
                    Address:=Cust."Current Address";
                    PostCode:=Cust."Post Code";
                    //PinNumber:=Cust."VAT Registration No.";
                    Email:=Cust."E-Mail";
                    Employer:=Cust."Employer Code";
                    Currency:='KES';
                    if (Loans."Loans Category-SASRA" = Loans."loans category-sasra" ::Perfoming)  then begin
                    Acctstatus:='F';
                    end else if (Loans."Loans Category-SASRA"  = Loans."loans category-sasra" ::Watch)  then begin
                    Acctstatus:='F';
                    end else if (Loans."Loans Category-SASRA"  = Loans."loans category-sasra" ::Substandard)  then begin
                    Acctstatus:='B';
                    end else if (Loans."Loans Category-SASRA"  = Loans."loans category-sasra" ::Doubtful)  then begin
                    Acctstatus:='B';
                    end else if (Loans."Loans Category-SASRA"  = Loans."loans category-sasra" ::Loss)  then begin
                    Acctstatus:='B';
                    end;
                    
                    Loanproduct:='H';
                    
                    if Loans.Repayment < 0 then begin
                    LastPaidAmount:=-Loans.Repayment;
                    end;
                    
                    /*IF Loans."Number Of Days"<=0 THEN BEGIN
                    OVDDATE:=0D;
                    END ELSE BEGIN
                    OVDDATE:=Loans."Last Pay Date";
                    END;*/
                    
                    
                    RepaymentFrequency:='M';
                    Security:='S';
                    if Cust."Single Party/Multiple" = Cust."single party/multiple"::Single then begin
                    Category:='S';
                    end else begin
                    Category:='J';
                    end;
                    /*
                    IF Cust."Global Dimension 2 Code" ='HEAD'THEN BEGIN
                    BranchCodes:='N131001';
                    BranchCodesNA:='HEAD OFFICE';
                    END ELSE IF  Cust."Global Dimension 2 Code" ='ELD' THEN BEGIN
                    BranchCodes:='N131002';
                    BranchCodesNA:='ELDORET';
                    END ELSE IF  Cust."Global Dimension 2 Code" ='KSM' THEN BEGIN
                    BranchCodes:='N131003';
                    BranchCodesNA:='KISUMU';
                    END ELSE IF  Cust."Global Dimension 2 Code" ='MSA' THEN BEGIN
                    BranchCodes:='N131004';
                    BranchCodesNA:='MOMBASA';
                    END ELSE  IF  Cust."Global Dimension 2 Code" ='NBI' THEN  BEGIN
                    BranchCodes:='N131005';
                    BranchCodesNA:='NAIROBI';
                    END ELSE IF  Cust."Global Dimension 2 Code" ='NKR'THEN BEGIN
                    BranchCodes:='N131006';
                    BranchCodesNA:='NAKURU';
                    END ELSE IF  Cust."Global Dimension 2 Code" ='OLK' THEN BEGIN
                    BranchCodes:='N131007';
                    BranchCodesNA:='OLKARIA';
                    END;
                    */
                    BranchCodes:='WANG''URU';
                    if Cust.Gender=Cust.Gender::Male then begin
                    if Cust."Marital Status"=Cust."marital status"::Married then begin
                    Mstatus:='M';
                    end else begin
                    Mstatus:='S';
                    end;
                    Title:='Mr.';
                    Genders:='M';
                    end else begin
                    if Cust."Marital Status"=Cust."marital status"::Married then begin
                    Mstatus:='M';
                    Title:='Mrs.';
                    end else begin
                    Title:='MISS';
                    Mstatus:='S';
                    end;
                    Genders:='F';
                    end;
                    end;
                    
                    if (Loans."Loans Category-SASRA" =Loans."loans category-sasra"::Perfoming) or (Loans."Loans Category-SASRA" =Loans."loans category-sasra" ::Watch) then begin
                    Performings:='A';
                    end else begin
                    Performings:='B';
                    end;

                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    var
        Cust: Record Members;
        Vend: Record Vendor;
        CompanyInformation: Record "Company Information";
}

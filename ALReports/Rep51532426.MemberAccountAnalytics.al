report 51532426 "Member Account Analytics"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Member Account Analytics.rdl';
    PreviewMode = Normal;

    dataset
    {
        dataitem(Accounts; "Savings Accounts")
        {
            RequestFilterFields = "No.";
            column(SerialNo; SerialNo)
            {
            }
            column(Account_No; Accounts."No.")
            {
            }
            column(Member_Name; Accounts.Name)
            {
            }
            column(Member_No; Accounts."Member No.")
            {
            }
            column(Account_Type; Accounts."Product Type")
            {
            }
            column(Account_Name; Accounts."Product Name")
            {
            }
            column(Account_Dim1; Accounts."Global Dimension 2 Code")
            {
            }
            column(Account_PhoneNo; Accounts."Mobile Phone No")
            {
            }
            column(Account_Balance; Accounts."Balance (LCY)")
            {
            }
            column(Counter_1; RecordCount)
            {
            }
            column(PeriodFilter; DateFilter)
            {
            }

            trigger OnAfterGetRecord();
            begin
                SerialNo += 1;
                IF SerialNo > RecordCount THEN CurrReport.BREAK;
            end;

            trigger OnPreDataItem();
            begin
                CLEAR(SerialNo);
                Accounts.SETCURRENTKEY("Balance (LCY)");
                Accounts.SETASCENDING("Balance (LCY)", FALSE);
                Accounts.SETFILTER("Date Filter", DateFilter);
            end;
        }
        dataitem(Loans; Loans)
        {
            DataItemTableView = SORTING("Loan No.")
                                WHERE(Posted = CONST(true));
            RequestFilterFields = "Loan No.";
            column(LoanIndex; LoanIndex)
            {
            }
            column(Loan_No; Loans."Loan No.")
            {
            }
            column(Loan_Owner; Loans."Member No.")
            {
            }
            column(Loan_Type; Loans."Loan Product Type")
            {
            }
            column(Loan_Description; Loans."Loan Product Type Name")
            {
            }
            column(Loan_Amount; Loans."Approved Amount")
            {
            }
            column(Loan_Interest; Loans."Outstanding Interest")
            {
            }
            column(Loan_Balance; Loans."Outstanding Balance")
            {
            }
            column(Loan_Total; Loans."Outstanding Balance")
            {
            }
            column(Company_Name; Company.Name)
            {
            }
            column(Company_Address; Company."Address 2")
            {
            }
            column(Company_Picture; Company.Picture)
            {
            }
            column(Counter_2; RecordCount)
            {
            }

            trigger OnAfterGetRecord();
            var
                CreditLedgerEntry: Record "Credit Ledger Entry";
            begin
                LoanIndex += 1;
                IF LoanIndex > RecordCount THEN CurrReport.BREAK;
            end;

            trigger OnPreDataItem();
            begin
                CLEAR(LoanIndex);
                Loans.SETFILTER("Date Filter", DateFilter);
                Loans.SETCURRENTKEY("Outstanding Balance");
                Loans.SETASCENDING("Outstanding Balance", FALSE);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Start Date"; StartDate)
                {
                    ApplicationArea = All;
                }
                field("End Date"; EndDate)
                {
                    ApplicationArea = All;
                }
                field("Records to Display"; RecordCount)
                {
                    ApplicationArea = All;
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

    trigger OnPreReport();
    var
        CountryRegion: Record "Country/Region";
        TheCountry: Text;
    begin
        Company.GET;
        Company.CALCFIELDS(Picture);
        /*WITH Company DO BEGIN
        
          TheCountry:='Kenya';
          IF VALIDATION.EMPTY(City) THEN City:='Nairobi';
          IF VALIDATION.EMPTY(Address) THEN Address:='001';
        
          CountryRegion.RESET;
          CountryRegion.SETRANGE(Code, "Country/Region Code");
          IF CountryRegion.FINDFIRST THEN TheCountry:=CountryRegion.Name;
        
          "Address 2":=STRSUBSTNO('%1, %2, %3',Address,City,TheCountry);
        
        END;
        */
        IF (RecordCount = 0) THEN RecordCount := 10;

        IF EndDate = 0D THEN EndDate := TODAY;
        IF EndDate > TODAY THEN ERROR(ErrDateFilter);
        IF StartDate > TODAY THEN ERROR(ErrDateFilter);
        IF StartDate > EndDate THEN ERROR(ErrStartDate);

        CASE StartDate = 0D OF
            TRUE:
                DateFilter := STRSUBSTNO('..%1', EndDate);
            FALSE:
                DateFilter := STRSUBSTNO('%1..%2', StartDate, EndDate);
        END;

    end;

    var
        SerialNo: Integer;
        LoanIndex: Integer;
        StartDate: Date;
        EndDate: Date;
        FilterDate: Date;
        RecordCount: Integer;
        DateFilter: Text[150];
        //VALIDATION: Codeunit "39004241";
        ErrDateFilter: Label 'The Date Filters cannot be past the Current Date (Today)';
        ErrStartDate: Label 'The Start Date cannot be greater than the End Date';
        Company: Record "Company Information";
}


// ====================================
// CRB JSON DATA STORAGE TABLE
// ====================================

table 51533007 "CRB JSON Data Storage"
{
    Caption = 'CRB JSON Data Storage';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Transaction ID"; Text[100])
        {
            Caption = 'Transaction ID';
        }
        field(3; "Loan No."; Code[50])
        {
            Caption = 'Loan No.';
            TableRelation = Loans."Loan No.";
        }
        field(4; "Member No."; Code[50])
        {
            Caption = 'Member No.';
            TableRelation = Members."No.";
        }
        field(5; "Member Name"; Text[100])
        {
            Caption = 'Member Name';
        }
        field(6; "Operation Type"; Option)
        {
            Caption = 'Operation Type';
            OptionMembers = "Monthly Submission","Daily Submission","Delist Loan","Validation Check","Error Check";
            OptionCaption = 'Monthly Submission,Daily Submission,Delist Loan,Validation Check,Error Check';
        }
        field(7; "Request JSON"; Blob)
        {
            Caption = 'Request JSON';
            DataClassification = CustomerContent;
        }
        field(8; "Response JSON"; Blob)
        {
            Caption = 'Response JSON';
            DataClassification = CustomerContent;
        }
        field(9; "HTTP Status Code"; Integer)
        {
            Caption = 'HTTP Status Code';
        }
        field(10; "API Endpoint"; Text[250])
        {
            Caption = 'API Endpoint';
        }
        field(11; "Submission Date"; Date)
        {
            Caption = 'Submission Date';
        }
        field(12; "Submission Time"; Time)
        {
            Caption = 'Submission Time';
        }
        field(13; "Reference Code"; Text[100])
        {
            Caption = 'Reference Code';
        }
        field(14; "Outstanding Balance"; Decimal)
        {
            Caption = 'Outstanding Balance';
        }
        field(15; "Days in Arrears"; Integer)
        {
            Caption = 'Days in Arrears';
        }
        field(16; "Loan Product"; Text[50])
        {
            Caption = 'Loan Product';
        }
        field(17; "Loan Issue Date"; Date)
        {
            Caption = 'Loan Issue Date';
        }
        field(18; "Loan Maturity Date"; Date)
        {
            Caption = 'Loan Maturity Date';
        }
        field(19; "Interest Rate"; Decimal)
        {
            Caption = 'Interest Rate';
        }
        field(20; "Installment Amount"; Decimal)
        {
            Caption = 'Installment Amount';
        }
        field(21; "Payment Frequency"; Text[20])
        {
            Caption = 'Payment Frequency';
        }
        field(22; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
        }
        field(23; "Collateral Type"; Text[50])
        {
            Caption = 'Collateral Type';
        }
        field(24; "Collateral Value"; Decimal)
        {
            Caption = 'Collateral Value';
        }
        field(25; "Guarantor Info"; Text[250])
        {
            Caption = 'Guarantor Info';
        }
        field(26; "Member ID Number"; Text[20])
        {
            Caption = 'Member ID Number';
        }
        field(27; "Member Phone"; Text[20])
        {
            Caption = 'Member Phone';
        }
        field(28; "Member Email"; Text[100])
        {
            Caption = 'Member Email';
        }
        field(29; "Success"; Boolean)
        {
            Caption = 'Success';
        }
        field(30; "Error Message"; Text[250])
        {
            Caption = 'Error Message';
        }
        field(31; "Batch No."; Code[50])
        {
            Caption = 'Batch No.';
        }
        field(32; "Created By"; Text[50])
        {
            Caption = 'Created By';
        }
        field(33; "Created Date Time"; DateTime)
        {
            Caption = 'Created Date Time';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Transaction; "Transaction ID")
        {
        }
        key(Loan; "Loan No.", "Submission Date")
        {
        }
        key(Member; "Member No.", "Submission Date")
        {
        }
        key(Operation; "Operation Type", "Submission Date")
        {
        }
    }

    // Helper procedures to read/write JSON data
    procedure SetRequestJSON(JSONText: Text)
    var
        OutStream: OutStream;
    begin
        "Request JSON".CreateOutStream(OutStream);
        OutStream.WriteText(JSONText);
    end;

    procedure GetRequestJSON(): Text
    var
        InStream: InStream;
        JSONText: Text;
    begin
        "Request JSON".CreateInStream(InStream);
        InStream.ReadText(JSONText);
        exit(JSONText);
    end;

    procedure SetResponseJSON(JSONText: Text)
    var
        OutStream: OutStream;
    begin
        "Response JSON".CreateOutStream(OutStream);
        OutStream.WriteText(JSONText);
    end;

    procedure GetResponseJSON(): Text
    var
        InStream: InStream;
        JSONText: Text;
    begin
        "Response JSON".CreateInStream(InStream);
        InStream.ReadText(JSONText);
        exit(JSONText);
    end;
}
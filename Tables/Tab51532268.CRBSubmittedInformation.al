table 51533006 "CRB Submitted Information"
{
    Caption = 'CRB Submitted Information';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Trx_id; Text[100])
        {
            Caption = 'Trx_id';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(3; Api_code; Text[250])
        {
            Caption = 'Api_code';
        }
        field(4; Has_Error; Boolean)
        {
            Caption = 'Has_Error';
        }
        field(5; Success; Boolean)
        {
            Caption = 'Success';
        }
        field(6; "Member No."; Code[100])
        {
            Caption = 'Member No.';
        }
        field(7; "Member Name"; Code[100])
        {
            Caption = 'Member Name';
        }
        field(8; "SubmissionType"; Option)
        {
            OptionMembers = D,M;
        }
    }
    keys
    {
        key(PK; Trx_id)
        {
            Clustered = true;
        }
    }
}

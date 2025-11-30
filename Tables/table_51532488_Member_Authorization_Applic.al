#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532488 "Member Authorization Applic"
{
    LookupPageID = "Signatories Application";

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"Account No";Code[20])
        {
            Description = 'LookUp to Member Application Table';
        }
        field(3;Names;Text[50])
        {
            NotBlank = true;
        }
        field(4;"Date Of Birth";Date)
        {

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date Of Birth" > Today then
                  Error(DateofBirthError);
            end;
        }
        field(6;"ID Number";Code[50])
        {
        }
        field(7;"Make Withdrawals";Boolean)
        {
        }
        field(8;"Apply Loans";Boolean)
        {
        }
        field(10;Picture;Blob)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(11;Signature;Blob)
        {
            Caption = 'Signature';
            SubType = Bitmap;
        }
        field(15;"Entry Type";Option)
        {
            OptionCaption = 'Initial,Changes';
            OptionMembers = Initial,Changes;
        }
        field(16;UnAuthorize;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Account No","Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

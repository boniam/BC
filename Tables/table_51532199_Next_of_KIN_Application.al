#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532199 "Next of KIN Application"
{
    LookupPageID = "Next of KIN Application";

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "Account No"; Code[20])
        {
            Description = 'LookUp to Member Application Table';
        }
        field(3; Name; Text[50])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                Name := UpperCase(Name);
            end;
        }
        field(4; Relationship; Text[30])
        {
            Description = 'LookUp to Relationships Table';
            TableRelation = "Relationship Types";
        }
        field(5; Beneficiary; Boolean)
        {
        }
        field(6; "Date of Birth"; Date)
        {

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date of Birth" > Today then
                    Error(DateofBirthError);
            end;
        }
        field(7; Address; Text[30])
        {
        }
        field(8; Telephone; Code[20])
        {
            Caption = 'Mobile No.';
            CharAllowed = '0123456789';
        }
        field(9; Fax; Code[10])
        {
        }
        field(10; Email; Text[30])
        {

            //TODO trigger OnValidate()
            // begin
            //     smtpMail.CheckValidEmailAddresses(Email);
            // end;
        }
        field(11; "ID No."; Code[20])
        {

            trigger OnValidate()
            begin
                "ID No." := DelChr("ID No.", '=', 'A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|+|-|_');
                FieldLength("ID No.", 10);
            end;
        }
        field(12; "%Allocation"; Decimal)
        {
            MinValue = 0;

            trigger OnValidate()
            begin
                TotalA := 0;

                NOK.Reset;
                //NOK.SETRANGE(NOK."Entry No.","Entry No.");
                NOK.SetRange(NOK."Account No", Rec."Account No");
                if NOK.Find('-') then begin
                    NOK.CalcSums("%Allocation");
                    TotalA := NOK."%Allocation" - xRec."%Allocation" + "%Allocation";
                end;
                if TotalA > 100 then
                    Error('Total allocation cannot be more than 100%.');
            end;
        }
        field(13; Type; Option)
        {
            OptionCaption = 'Next of Kin,Spouse,Benevolent Beneficiary,Family Member,Nominee';
            OptionMembers = "Next of Kin",Spouse,"Benevolent Beneficiary","Family Member",Nominee;

            trigger OnValidate()
            var
                BBFEntitlement: Record "BBF Entitlement";
            begin
                //   Name:=' ';
                if Type = Type::Spouse then
                    Name := 'Spouse';
                case Type of
                    Type::"Benevolent Beneficiary":
                        begin
                            if BBFEntitlement.Get(Relationship) then begin
                                "BBF Entitlement Code" := BBFEntitlement.Code;
                                "BBF Entitlement" := BBFEntitlement.Amount;
                            end;
                        end;


                end;
            end;
        }
        field(14; Deceased; Boolean)
        {
            Editable = false;
        }
        field(15; "BBF Entitlement Code"; Code[10])
        {
            TableRelation = "BBF Entitlement".Code;

            trigger OnValidate()
            begin
                BEntitlement.Reset;
                BEntitlement.SetRange(Code, "BBF Entitlement Code");
                if BEntitlement.Find('-') then begin
                    "BBF Entitlement" := BEntitlement.Amount;
                end;
            end;
        }
        field(16; "BBF Entitlement"; Decimal)
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Account No", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = "%Allocation";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if MemberApplication.Get("Account No") then begin
            if MemberApplication.Status <> MemberApplication.Status::Open then
                Error('The document is not open for deletion');
        end;
    end;

    trigger OnInsert()
    begin
        if MemberApplication.Get("Account No") then begin
            if MemberApplication.Status <> MemberApplication.Status::Open then
                Error('The document is not open for insertion');
        end;
    end;

    trigger OnModify()
    begin
        if MemberApplication.Get("Account No") then begin
            if MemberApplication.Status <> MemberApplication.Status::Open then
                Error('The document is not open for modification');
        end;
    end;

    var
        NOK: Record "Next of KIN Application";
        TotalA: Decimal;
        NOK1: Record "Next of KIN Application";
        smtpMail: Codeunit "Email Message";
        BEntitlement: Record "BBF Entitlement";
        MemberApplication: Record "Member Application";


    procedure FieldLength(VarVariant: Text; FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
            Error(FieldLengthError, FldLength);
    end;
}

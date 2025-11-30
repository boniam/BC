#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532547 "BBF Requisation Lines"
{
    LookupPageID = "Next of KIN";

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Member No";Code[20])
        {
            Description = 'LookUp to Member Application Table';
            TableRelation = Members where ("No."=field("Member No"));

            trigger OnValidate()
            begin
                if AccountM.Get("Member No") then
                  Name:=AccountM.Name;
                AccountF.Reset;
                AccountF.SetRange("Member No.","Member No");
                if AccountF.Find('-') then
                "Account No.":=AccountF."No.";
            end;
        }
        field(3;Name;Text[50])
        {
            Editable = false;
            NotBlank = true;
        }
        field(4;Relationship;Text[30])
        {
            Description = 'LookUp to Relationships Table';
            Editable = false;
            TableRelation = "Relationship Types";
        }
        field(5;Beneficiary;Boolean)
        {
            Editable = false;
        }
        field(6;"Date of Birth";Date)
        {
            Editable = false;

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date of Birth" > Today then
                  Error(DateofBirthError);
            end;
        }
        field(7;Address;Text[30])
        {
            Editable = false;
        }
        field(8;Telephone;Code[20])
        {
            CharAllowed = '0123456789';
            Editable = false;
        }
        field(9;Fax;Code[10])
        {
        }
        field(10;Email;Text[30])
        {
        }
        field(11;"ID No.";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                "ID No.":=DelChr("ID No.",'=','A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|+|-|_');
                FieldLength("ID No.",10);
            end;
        }
        field(12;"%Allocation";Decimal)
        {
            Editable = false;
            MinValue = 0;
        }
        field(13;Type;Option)
        {
            Editable = false;
            OptionCaption = 'Next of Kin,Spouse,Benevolent Beneficiary,Family Member';
            OptionMembers = "Next of Kin",Spouse,"Benevolent Beneficiary","Family Member";
        }
        field(14;Deceased;Boolean)
        {
            Editable = false;
        }
        field(15;"BBF Entitlement Code";Code[10])
        {
            Editable = false;
            TableRelation = "BBF Entitlement".Code;
        }
        field(16;"BBF Entitlement";Decimal)
        {
            Editable = false;
        }
        field(17;"Line No.";Code[50])
        {
            Editable = false;
            TableRelation = "Payments Header"."No." where ("Payment Type"=const("Benevolent Claim"));
        }
        field(18;"Account No.";Code[80])
        {
            Editable = false;
        }
        field(19;"Next of Kin";Text[150])
        {
            TableRelation = "Next of KIN".Name where (Type=const("Benevolent Beneficiary"),
                                                      Deceased=const(false),
                                                      Beneficiary=const(true),
                                                      "Account No"=field("Member No"));

            trigger OnValidate()
            var
                Entitlement: Record "BBF Entitlement";
                MaxKinNo: Integer;
                ErrorOnMaxEntitlement: label 'Member has exhausted the Max. No. of -%1- entitlement under this category.Category is %2.';
                RunPeriodicTrans: Codeunit "Sacco Transactions";
                SavingsAccounts: Record "Savings Accounts";
            begin
                KinDetails.Reset;
                  KinDetails.SetRange(Name,"Next of Kin");
                  if KinDetails.Find('-') then
                      KinDetails.TestField("BBF Entitlement");
                      KinDetails.TestField("BBF Entitlement Code");
                      Relationship:=KinDetails.Relationship;
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange("Member No.","Member No");
                        SavingsAccounts.SetRange("Loan Disbursement Account",true);
                        if SavingsAccounts.Find('-') then
                          "Account No.":=SavingsAccounts."No.";
                      "BBF Entitlement":=KinDetails."BBF Entitlement";
                      "BBF Entitlement Code":=KinDetails."BBF Entitlement Code";
                      Beneficiary:=KinDetails.Beneficiary;
                      "ID No.":=KinDetails."ID No.";
                      Deceased:=KinDetails.Deceased;
                      Type:=KinDetails.Type;
                      "Date of Birth":=KinDetails."Date of Birth";
                      Address:=KinDetails.Address;

                   if Entitlement.Get("BBF Entitlement Code") then begin

                     KinDetails.Reset;
                     KinDetails.SetRange(Relationship,Relationship);
                     KinDetails.SetRange(Deceased,true);
                     if KinDetails.Find('-') then
                       repeat
                       MaxKinNo:=KinDetails.Count;
                       until KinDetails.Next=0;

                       if MaxKinNo > Entitlement."Max No." then Error(ErrorOnMaxEntitlement,MaxKinNo,Relationship);
                       end;
            end;
        }
        field(20;Posted;Boolean)
        {
        }
        field(21;"Header No";Code[20])
        {
        }
        field(22;"Loan No.";Code[20])
        {
            TableRelation = Loans where ("Loan Account"=field("Account No."));
        }
        field(23;"Transaction Type";Option)
        {
            OptionCaption = ' ,Loan,Repayment,Interest Due,Interest Paid,Bills,Appraisal';
            OptionMembers = " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;
        }
    }

    keys
    {
        key(Key1;"Entry No.","Header No","Member No")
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
        BHeader.Reset;
        BHeader.SetRange("No.","Line No.");
        BHeader.SetFilter(Status,'<>%1',BHeader.Status::Pending);
        if BHeader.Find('-') then begin
          Error(ErrorOnDelMod,BHeader.Status);
          end;
    end;

    trigger OnModify()
    begin
        BHeader.Reset;
        BHeader.SetRange("No.","Line No.");
        BHeader.SetFilter(Status,'<>%1',BHeader.Status::Pending);
        if BHeader.Find('-') then begin
          Error(ErrorOnDelMod,BHeader.Status);
          end;
    end;

    trigger OnRename()
    begin
        BHeader.Reset;
        BHeader.SetRange("No.","Line No.");
        BHeader.SetFilter(Status,'<>%1',BHeader.Status::Pending);
        if BHeader.Find('-') then begin
          Error(ErrorOnDelMod,BHeader.Status);
          end;
    end;

    var
        NOK: Record "Next of KIN";
        TotalA: Decimal;
        NOK1: Record "Next of KIN";
        AccountM: Record Members;
        KinDetails: Record "Next of KIN";
        AccountF: Record "Savings Accounts";
        BHeader: Record "Payments Header";
        ErrorOnDelMod: label 'You cannot DELETE or MODIFY a Document whose status is %1';


    procedure FieldLength(VarVariant: Text;FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
          Error(FieldLengthError,FldLength);
    end;
}

#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532498 "Delegate Group Mem Retirements"
{
    DrillDownPageID = "Delegate Group Retire Lists";
    LookupPageID = "Delegate Group Retire Lists";

    fields
    {
        field(1;"Code";Code[50])
        {
            Editable = false;
        }
        field(2;"Delegate Group Description";Text[100])
        {
            Editable = false;
        }
        field(3;"Electoral Zone";Code[50])
        {
            Description = 'lookup Electrol Zones/Area Svr Center (52018626) (Type=FILTER(Electral Zone))';
            Editable = false;
            TableRelation = "Electrol Zones/Area Svr Center".Code where (Type=filter("Electral Zone"));

            trigger OnValidate()
            begin
                ElectrolZonesAreaSvrCenter.Reset;
                ElectrolZonesAreaSvrCenter.SetRange(Code,"Electoral Zone");
                ElectrolZonesAreaSvrCenter.SetRange(Type,ElectrolZonesAreaSvrCenter.Type::"Electral Zone");
                if ElectrolZonesAreaSvrCenter.Find('-') then
                  begin
                    "Electoral Zone Name":=ElectrolZonesAreaSvrCenter.Description;
                    end;
            end;
        }
        field(4;"Electoral Zone Name";Text[100])
        {
            Editable = false;
        }
        field(5;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Global Dimension 1 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(6;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Global Dimension 2 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(7;"Created By";Code[50])
        {
            Editable = false;
        }
        field(8;"Creation Date";Date)
        {
            Editable = false;
        }
        field(9;"No. Series";Code[20])
        {
        }
        field(10;County;Code[50])
        {
            Editable = false;
            TableRelation = "Segment/County/Dividend/Signat".Code where (Type=const(County));

            trigger OnValidate()
            begin
                SegmentCountyDividendSignat.Reset;
                SegmentCountyDividendSignat.SetRange(Code,County);
                SegmentCountyDividendSignat.SetRange(Type,SegmentCountyDividendSignat.Type::County);
                if SegmentCountyDividendSignat.Find('-') then
                  begin
                    "County Name":=SegmentCountyDividendSignat.Description;;
                    end;
            end;
        }
        field(11;"Sub-County";Code[50])
        {
            Editable = false;
            TableRelation = "Segment/County/Dividend/Signat".Code where (Type=const("Sub-County"));

            trigger OnValidate()
            begin
                SegmentCountyDividendSignat.Reset;
                SegmentCountyDividendSignat.SetRange(Code,"Sub-County");
                SegmentCountyDividendSignat.SetRange(Type,SegmentCountyDividendSignat.Type::"Sub-County");
                if SegmentCountyDividendSignat.Find('-') then
                  begin
                    "Sub-County Name":=SegmentCountyDividendSignat.Description;;
                    end;
            end;
        }
        field(12;"County Name";Text[100])
        {
            Editable = false;
        }
        field(13;"Sub-County Name";Text[100])
        {
            Editable = false;
        }
        field(14;"Delegate Group";Code[50])
        {
            Description = '//Lookup to Delegate Groupss';
            TableRelation = "Delegate Groupss".Code;

            trigger OnValidate()
            begin
                DelegateGroups.Reset;
                DelegateGroups.SetRange(Code,"Delegate Group");
                if DelegateGroups.Find('-') then
                  begin
                      "Delegate Group Description":=DelegateGroups."Delegate Group Description";
                      "Electoral Zone":=DelegateGroups."Electoral Zone";
                      "Electoral Zone Name":=DelegateGroups."Electoral Zone Name";
                      "Global Dimension 1 Code":=DelegateGroups."Global Dimension 1 Code";
                      "Global Dimension 2 Code":=DelegateGroups."Global Dimension 2 Code";
                      County:=DelegateGroups.County;
                      "Sub-County":=DelegateGroups."Sub-County";
                      "County Name":=DelegateGroups."County Name";
                      "Sub-County Name":=DelegateGroups."Sub-County Name";
                      DelegateMemberss.Reset;
                      DelegateMemberss.SetRange(Code,"Delegate Group");
                      if DelegateMemberss.Find('-') then
                        begin
                        DelegateMemberss.DeleteAll;
                        end;
                      //Get Delegate members
                      DelegateMembers.Reset;
                      DelegateMembers.SetRange(Code,"Delegate Group");
                      if DelegateMembers.Find('-') then
                        begin
                          //DelegateMembers.DELETEALL;
                          repeat
                            DelegateMembersRetirement.Init;
                            DelegateMembersRetirement.Code:="Delegate Group";
                            DelegateMembersRetirement."Delegate MNO.":=DelegateMembers."Delegate MNO.";
                            DelegateMembersRetirement."Delegate Name":=DelegateMembers."Delegate Name";
                            DelegateMembersRetirement."Job Tittle":=DelegateMembers."Job Tittle";
                            DelegateMembersRetirement.Position:=DelegateMembers.Position;
                            DelegateMembersRetirement.Retired:=DelegateMembers.Retired;
                            DelegateMembersRetirement.Status:=DelegateMembers.Status;
                            DelegateMembersRetirement."Service Period":=DelegateMembers."Service Period";
                            DelegateMembersRetirement.Insert;
                            until DelegateMembers.Next=0;

                          end;
                  end;
            end;
        }
        field(15;Effected;Boolean)
        {
            Editable = false;
        }
        field(16;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending,Approved';
            OptionMembers = Open,Pending,Approved;
        }
        field(17;"Delegates Retired";Boolean)
        {
            Editable = false;
        }
        field(18;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(19;"Reason for retirement";Option)
        {
            OptionCaption = ',Death,Transfer,Resignation,Election,Impeachment';
            OptionMembers = ,Death,Transfer,Resignation,Election,Impeachment;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if Code = '' then begin
          MembNoSeries.Get;
          MembNoSeries.TestField(MembNoSeries."Delegate Sub Nos.");
          NoSeriesMgt.InitSeries(MembNoSeries."Delegate Sub Nos.",xRec."No. Series",0D,Code,"No. Series");
        "Created By":=UserId;
        "Creation Date":=Today;
        end;
    end;

    var
        ElectrolZonesAreaSvrCenter: Record "Electrol Zones/Area Svr Center";
        MembNoSeries: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SegmentCountyDividendSignat: Record "Segment/County/Dividend/Signat";
        DelegateGroups: Record "Delegate Groupss";
        DelegateMembers: Record "Delegate Memberss";
        DelegateMembersRetirement: Record "Delegate Members Retirementss";
        DelegateMemberss: Record "Delegate Members Retirementss";
}

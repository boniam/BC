#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532836 "HR Service BSC Lines"
{
    PageType = ListPart;
    SourceTable = "HR Individual Target Line";
    SourceTableView = where("Perspective Type" = const("Risk and Control"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Perspective Code"; Rec."Perspective Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Perspective Description"; Rec."Perspective Description")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Objective; Rec.Objective)
                {
                    ApplicationArea = All;
                    Editable = TargetSettingStatus;
                    Enabled = TargetSettingStatus;
                }
                field(Strategy; Rec.Strategy)
                {
                    ApplicationArea = All;
                }
                field(Measures; Rec.Measures)
                {
                    ApplicationArea = All;
                }
                field(Baseline; Rec.Baseline)
                {
                    ApplicationArea = All;
                    Editable = BaselineScore;
                }
                field("Targeted Score"; Rec."Targeted Score")
                {
                    ApplicationArea = All;
                    Editable = TargetSettingStatus;
                    Enabled = TargetSettingStatus;
                }
                field(Change; Rec.Change)
                {
                    ApplicationArea = All;
                }
                field("Quarter 1"; Rec."Quarter 1")
                {
                    ApplicationArea = All;
                    Editable = Quarter1;
                    Enabled = Quarter1;
                }
                field("Mid Year Self Rating"; Rec."Mid Year Self Rating")
                {
                    ApplicationArea = All;
                    Editable = SelfMid;
                }
                field("Mid Year Supervisor Rating"; Rec."Mid Year Supervisor Rating")
                {
                    ApplicationArea = All;
                    Editable = SupMid;
                }
                field("Agreed Mid Year Rating"; Rec."Agreed Mid Year Rating")
                {
                    ApplicationArea = All;
                    Editable = AgreedMid;
                }
                field("Quarter 3"; Rec."Quarter 3")
                {
                    ApplicationArea = All;
                    Editable = Quarter3;
                }
                field("Self Rating"; Rec."Self Rating")
                {
                    ApplicationArea = All;
                    Caption = '<End Year Self Rating>';
                    Editable = SelfRating;
                    Enabled = SelfRating;
                }
                field("Supervisor Rating"; Rec."Supervisor Rating")
                {
                    ApplicationArea = All;
                    Caption = '<End Year Supervisor Rating>';
                    Editable = SupervisorRating;
                    Enabled = SupervisorRating;
                }
                field("Agreed End Year Rating"; Rec."Agreed End Year Rating")
                {
                    ApplicationArea = All;
                }
                field("Achieved Score"; Rec."Achieved Score")
                {
                    ApplicationArea = All;
                    Editable = AppraisalStatus;
                    Enabled = AppraisalStatus;
                }
                field("Agreed Rating"; Rec."Agreed Rating")
                {
                    ApplicationArea = All;
                    Editable = AgreedRating;
                    Enabled = AgreedRating;
                }
                field("Unachieved Targets"; Rec."Unachieved Targets")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Appraisee Comments"; Rec."Appraisee Comments")
                {
                    ApplicationArea = All;
                    Editable = SelfRating;
                    Enabled = SelfRating;
                }
                field("Appraiser Comments"; Rec."Appraiser Comments")
                {
                    ApplicationArea = All;
                    Editable = SupervisorRating;
                    Enabled = SupervisorRating;
                }
                field("Perspective Type"; Rec."Perspective Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        FnEdittableUnedittable;

        Rec."Perspective Type" := Rec."perspective type"::"Risk and Control";
    end;

    trigger OnInit()
    begin
        FnEdittableUnedittable;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        FnEdittableUnedittable;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        FnEdittableUnedittable;

        Rec."Perspective Type" := Rec."perspective type"::"Risk and Control";
    end;

    trigger OnOpenPage()
    begin
        FnEdittableUnedittable;
    end;

    var
        TargetSettingStatus: Boolean;
        AppraisalStatus: Boolean;
        SupervisorRating: Boolean;
        AgreedRating: Boolean;
        SelfRating: Boolean;
        BaselineScore: Boolean;
        TargetedScore: Boolean;
        ChangeScore: Boolean;
        SelfMid: Boolean;
        Supmid: Boolean;
        Selfend: Boolean;
        Supend: Boolean;
        AgreedMid: Boolean;
        Quarter1: Boolean;
        Quarter3: Boolean;
        AgreedEnd: Boolean;
        AppraiserComm: Boolean;
        Appraiseecomm: Boolean;
        Strategy: Boolean;
        Measures: Boolean;


    procedure FnEdittableUnedittable()
    begin
        Rec.CalcFields(Rec."Appraisal Type", Rec.Status);

        if (Rec."Appraisal Type" = Rec."appraisal type"::"Target Setting") then begin
            TargetSettingStatus := true;
            AppraisalStatus := false;
            SupervisorRating := false;
            AgreedRating := false;
            SelfRating := false;
        end else
            if (Rec."Appraisal Type" = Rec."appraisal type"::"Quarter 1") then begin
                TargetSettingStatus := false;
                AppraisalStatus := false;
                SupervisorRating := true;
                AgreedRating := false;
                SelfRating := true;
            end else
                if (Rec."Appraisal Type" = Rec."appraisal type"::"Appraisal Review") then begin
                    TargetSettingStatus := false;
                    AppraisalStatus := true;
                    SupervisorRating := false;
                    AgreedRating := true;
                    SelfRating := false;
                end else
                    if (Rec."Appraisal Type" = Rec."appraisal type"::"End Year Appraisal") then begin
                        TargetSettingStatus := false;
                        AppraisalStatus := false;
                        SupervisorRating := true;
                        AgreedRating := true;
                        SelfRating := true;
                    end;


        /*
         IF (("Appraisal Type"="Appraisal Type"::"Target Setting") OR ("Appraisal Type"="Appraisal Type"::"End Year Appraisal"))
          AND (Status=Status::Open) THEN BEGIN
         TargetSettingStatus:=TRUE;
         AppraisalStatus:=TRUE;
         SupervisorRating:=FALSE;
         AgreedRating:=FALSE;
         SelfRating:=TRUE;
         END ELSE
         IF ("Appraisal Type"="Appraisal Type"::"Appraisal Review") AND (Status=Status::Open) THEN BEGIN
         TargetSettingStatus:=TRUE;
         AppraisalStatus:=FALSE;
         SupervisorRating:=FALSE;
         AgreedRating:=FALSE;
         SelfRating:=FALSE;
         END ELSE
         IF ("Appraisal Type"="Appraisal Type"::"Appraisal Review") AND (Status<>Status::Open) THEN BEGIN
         TargetSettingStatus:=FALSE;
         AppraisalStatus:=FALSE;
         SupervisorRating:=FALSE;
         AgreedRating:=FALSE;
         SelfRating:=FALSE;
         END ELSE
         IF (("Appraisal Type"="Appraisal Type"::"Target Setting") OR ("Appraisal Type"="Appraisal Type"::"End Year Appraisal"))
         AND (Status=Status::"Pending Approval") THEN BEGIN
         TargetSettingStatus:=FALSE;
         AppraisalStatus:=FALSE;
         SupervisorRating:=TRUE;
         AgreedRating:=TRUE;
         SelfRating:=FALSE;
         END ELSE
         IF (("Appraisal Type"="Appraisal Type"::"Target Setting") OR ("Appraisal Type"="Appraisal Type"::"End Year Appraisal"))
         AND (Status=Status::Approved) THEN BEGIN
         TargetSettingStatus:=FALSE;
         AppraisalStatus:=FALSE;
         SupervisorRating:=FALSE;
         AgreedRating:=FALSE;
         SelfRating:=FALSE;
         END;
         IF (Status=Status::Posted) THEN BEGIN
         TargetSettingStatus:=FALSE;
         AppraisalStatus:=FALSE;
         SupervisorRating:=FALSE;
         AgreedRating:=FALSE;
         SelfRating:=FALSE;
         END
         */
        Rec.CalcFields(Rec."Appraisal Type", Rec.Status);

        if (Rec."Appraisal Type" = Rec."appraisal type"::"Target Setting") then begin
            TargetSettingStatus := true;
            AppraisalStatus := false;
            SupervisorRating := false;
            AgreedRating := false;
            SelfRating := false;
            Quarter1 := false;
            Quarter3 := false;
            AgreedEnd := false;
            BaselineScore := true;
            // Measures:=FALSE;
            // Strategy:=FALSE;
        end else

            if (Rec."Appraisal Type" = Rec."appraisal type"::"Quarter 1") then begin
                TargetSettingStatus := true;
                AppraisalStatus := false;
                SupervisorRating := false;
                AgreedRating := false;
                SelfRating := false;
                Quarter1 := true;
                Quarter3 := false;
                AgreedEnd := false;
                TargetSettingStatus := false;
                BaselineScore := false;
                //Measures:=FALSE;
                //Strategy:=FALSE;
            end else

                if (Rec."Appraisal Type" = Rec."appraisal type"::"Appraisal Review") then begin
                    TargetSettingStatus := false;
                    AppraisalStatus := true;
                    SupervisorRating := true;
                    AgreedRating := false;
                    SelfRating := false;
                    BaselineScore := false;
                    SelfMid := true;
                    Supmid := true;
                    AgreedMid := true;
                    //Measures:=FALSE;
                    //Strategy:=FALSE;
                end else

                    if (Rec."Appraisal Type" = Rec."appraisal type"::"Quarter 3") then begin
                        TargetSettingStatus := false;
                        AppraisalStatus := false;
                        SupervisorRating := false;
                        AgreedRating := false;
                        SelfRating := false;
                        Quarter1 := false;
                        Quarter3 := true;
                        AgreedEnd := false;
                        AgreedMid := false;

                    end else

                        if (Rec."Appraisal Type" = Rec."appraisal type"::"End Year Appraisal") then begin
                            TargetSettingStatus := false;
                            AppraisalStatus := false;
                            SupervisorRating := true;
                            AgreedRating := false;
                            SelfRating := true;
                            Quarter1 := false;
                            Quarter3 := false;
                            AgreedEnd := true;
                            AgreedMid := false;
                            Appraiseecomm := true;
                            AppraiserComm := true;
                            //Measures:=FALSE;
                            //Strategy:=FALSE;
                            BaselineScore := false;
                        end;

    end;
}


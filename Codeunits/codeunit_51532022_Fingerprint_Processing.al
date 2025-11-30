#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532022 "Fingerprint Processing"
{

    trigger OnRun()
    begin
    end;

    var
        //TODO     RunMyExecutable: dotnet Process;
        //     wSHShell: Automation WshShell;
        // _runModally: Boolean;
        dummyInt: Integer;
        _commandLine: Text;
        Members: Record Members;


    procedure GetAuthentication(MemberNo: Code[20]; GuidValue: Guid; AuthStatus: Integer)
    var
        FingerPrintAuthentication: Record "FingerPrint Authentication";
    begin
        FingerPrintAuthentication.Init;
        FingerPrintAuthentication."Member No." := MemberNo;
        FingerPrintAuthentication.Guid := GuidValue;
        FingerPrintAuthentication."Authentication Status" := AuthStatus;
        FingerPrintAuthentication.Insert(true);
    end;

    //TODO trigger Runmyexecutable::OutputDataReceived(sender: Variant;e: dotnet DataReceivedEventArgs)
    // begin
    // end;

    // trigger Runmyexecutable::ErrorDataReceived(sender: Variant;e: dotnet DataReceivedEventArgs)
    // begin
    // end;

    // trigger Runmyexecutable::Exited(sender: Variant;e: dotnet EventArgs)
    // begin
    // end;

    // trigger Runmyexecutable::Disposed(sender: Variant;e: dotnet EventArgs)
    // begin
    // end;
}


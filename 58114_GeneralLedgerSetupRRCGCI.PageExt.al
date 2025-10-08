pageextension 58114 GeneralLedgerSetupRRCGCI extends "General Ledger Setup"
{
    layout
    {   //1323 ++
        addlast(General)
        {
            field(EmailJobQueue; Rec.EmailJobQueue)
            {
                ApplicationArea = All;
                Caption = 'Email Of Job Queue';
                ToolTip = 'Enter the email address to receive the Error Log of Job Queue';
            }
        }
        //1323 --
    }
}
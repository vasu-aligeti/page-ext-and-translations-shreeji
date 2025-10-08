pageextension 58113 "Job Queue Entry Card Ext" extends "Job Queue Entry Card"
{
    layout
    {
        //1323 ++
        addafter(Status)
        {
            field("Email Address on Error DEI"; rec.EmailAddressonErrorDEI)
            {
                ApplicationArea = All;
                Caption = 'Email Address';
                ToolTip = 'Email Address to send error notification';
            }
        }
        //1323 -- 
    }
}

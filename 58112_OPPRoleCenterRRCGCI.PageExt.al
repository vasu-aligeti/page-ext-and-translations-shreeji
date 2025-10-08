pageextension 58112 OPPRoleCenterRRCG extends "OPP Role Center"
{
    layout
    {
        //1163
        addbefore("Pmt. Import Information")
        {
            part(DocumentCaptureActivities; "CDC Doc. Capture Activities")
            {
                ApplicationArea = All;
                Caption = 'Continia Document Capture Activities';
            }

        }
        //1163
        addafter("Pmt. Export Information")
        {

            part("CDO Unhandled"; "CDO Unhandled")
            {
                ApplicationArea = ALL;
            }
            part("CDO Unhandled Purchase"; "CDO Unhandled Purchase")
            {
                ApplicationArea = ALL;
            }
        }
    }
}

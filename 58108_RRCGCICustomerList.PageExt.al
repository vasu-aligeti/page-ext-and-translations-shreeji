pageextension 58108 RRCGCICustomerList extends "Customer List"
{
    layout
    {
        //1039
        addlast(Control1)
        {
            field("Document Sending Profile"; Rec."Document Sending Profile")
            {
                ApplicationArea = All;
            }
        }
        //1039

        addafter("Salesperson Code")
        {
            field("RRCG CI Salespeople Name"; Rec."RRCG CI Salespeople Name")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Salesperson', DEU = 'Verkäufer';
                Editable = false;
                Visible = true;
            }
        }
        addafter("Name 2")
        {
            field(City; Rec.City)
            {
                ApplicationArea = all;
            }
        }
        modify("Salesperson Code")
        {
            Visible = false;
        }
        //1324 ++
        addafter("Name 2")
        {
            //1404 ++
            field(Address; Rec.Address)
            {
                ApplicationArea = All;
            }
            field("Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
            }
            //1404 --
            field("E-Mail"; rec."E-Mail")
            {
                ApplicationArea = All;
            }

        }
        //1324 --
    }
}
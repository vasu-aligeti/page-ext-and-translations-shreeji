pageextension 58109 RRCGCICustomerCard extends "Customer Card"
{
    layout
    {
        //1182
        addlast(General)
        {
            field("Vendor No. with Customer"; Rec.VendorNowithCustomer)
            {
                ApplicationArea = All;
            }
        }
        //1182
        addafter("Payment Terms Code")
        {
            field("RRCG CI Payment Term Desc."; Rec."RRCG CI Payment Term Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Payment Term', DEU = 'Zahlungsfrist';
            }
        }
        addafter("Payment Method Code")
        {
            field("RRCG CI Payment Method Desc."; Rec."RRCG CI Payment Method Desc.")
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
        }
        //64 Make "Payment Method" field available

        addafter("Reminder Terms Code")
        {
            field(RRCGCIReminderTermsDesc; Rec.RRCGCIReminderTermsDesc)
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
        }

        addafter("Salesperson Code")
        {
            field("RRCG CI Salespeople Name"; Rec."RRCG CI Salespeople Name")
            {
                ApplicationArea = all;
                Caption = 'Salesperson';
            }
        }

        modify("Salesperson Code")
        {
            Visible = false;
        }
        modify("Payment Terms Code")
        {
            Visible = false;
        }
        modify("Payment Method Code")
        {
            Visible = false;
        }
        modify("Reminder Terms Code")
        {
            Visible = false;
        }
    }
    actions
    {
        addlast(processing)
        {
            action(OpenOPPCustLedEntry)
            {
                Caption = 'Open Opp Cust. Led. Entries';
                Image = Open;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "OPP Customer Ledger Entries";
                RunPageLink = "Customer No." = field("No.");
            }
        }
        //805 Change log mgt merger by Masroor

        addlast("&Customer")
        {
            action(ChangeLogRRCGCI)
            {
                ApplicationArea = All;
                Image = ChangeLog;
                Caption = 'Change Log';
                Enabled = rec."No." <> '';
                trigger OnAction()
                var
                    GenFunc: Codeunit "RRCG LOG Generic Function";
                begin
                    GenFunc.OpenChangeLog(18, rec."No.");
                end;
            }
        }
    }
}
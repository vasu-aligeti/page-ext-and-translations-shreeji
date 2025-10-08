pageextension 58138 PurchaseOrderListRRCGCI extends "Purchase Order List"
{
    layout
    {
        addlast(Control1)
        {
            field(SalesOrderNoRRCGCI; Rec.SalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
            }
            //404 Nachverfolgung von Buchungen im System
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            //663
            field(HaveAttachmentRRCGCI; Rec.HaveAttachmentRRCGCI)
            {
                ApplicationArea = All;
            }
            //663
            //404 Nachverfolgung von Buchungen im System
        }
        //293 show "promised receive day" in overview of POs
        //285 Show "Promised Receiving date" from header in PO Overview
        addafter("Requested Receipt Date")
        {
            field("Promised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = all;
            }
        }
        //293 show "promised receive day" in overview of POs
        //285 Show "Promised Receiving date" from header in PO Overview
    }

    actions
    {
        //805 Change log mgt merger by Masroor

        addlast("O&rder")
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
                    GenFunc.OpenChangeLog(38, 39, rec."No.");
                end;
            }
        }
        //805 Change log mgt merger by Masroor

    }

    //245 Certain User must have access only to PO for vendor K700074
    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        Rec.SetCurrentKey("Document Type", "No.");
        Rec.Ascending(false);

        UserSetup.SetRange("User ID", UserId);
        If UserSetup.FindFirst() then;

        IF UserSetup."Vendor No. for Purchase Filter" <> '' then begin
            Rec.FilterGroup(10);
            Rec.SetFilter("Buy-from Vendor No.", UserSetup."Vendor No. for Purchase Filter");
            Rec.FilterGroup(0);
        end;
    end;
    //245 Certain User must have access only to PO for vendor K700074

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}
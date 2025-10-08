pageextension 58105 RRCGCISalesOrders extends "Sales Order List"
{
    layout
    {
        addafter("Sell-to Customer Name")
        {
            field(legacySONoRRCGCI; Rec.legacySONoRRCGCI)
            {
                ApplicationArea = all;
            }
        }
        addafter("External Document No.")
        {
            //504
            //field("Your Reference"; Rec."Your Reference")
            //{
            //ApplicationArea = all;
            //Editable = false;
            //}
            //504
        }
        addlast(Control1)
        {
            field("Release DateTime"; Rec."Release DateTime")
            {
                ApplicationArea = all;
            }
            field(ApprovedbyCustomer; Rec.ApprovedbyCustomer)
            {
                ApplicationArea = all;
            }
            field("Last Email Sent DateTime"; Rec."Last Email Sent DateTime")
            {
                ApplicationArea = all;
            }
            //73 Provide customer delivery address info in overview
            field("Ship-to Address"; Rec."Ship-to Address")
            {
                ApplicationArea = all;
            }
            field("Ship-to Address 2"; Rec."Ship-to Address 2")
            {
                ApplicationArea = all;
            }
            field("Ship-to City"; Rec."Ship-to City")
            {
                ApplicationArea = all;
            }
            //73 Provide customer delivery address info in overview
            //404 Nachverfolgung von Buchungen im System
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System

            //635 Verkaufsaufträge - neue Spalte "Betrag, Rest was von diesem Auftrag noch offen ist"
            field(NotInvoiceAmount; NotInvoiceAmount)
            {
                ApplicationArea = all;
                Caption = 'Quantity not shipped';
            }
            //635 Verkaufsaufträge - neue Spalte "Betrag, Rest was von diesem Auftrag noch offen ist"
        }

        addafter("Salesperson Code")
        {
            field("RRCG CI Salespeople Name"; Rec."RRCG CI Salespeople Name")
            {
                ApplicationArea = all;
            }
        }
        addafter("Requested Delivery Date")
        {
            field("Promised Delivery Date"; Rec."Promised Delivery Date")
            {
                ApplicationArea = all;
            }
        }
        modify("Salesperson Code")
        {
            Visible = false;
        }
        modify(PowerBIEmbeddedReportPart)
        {
            Visible = true;
        }
    }

    actions
    {
        addafter("Print Confirmation")
        {
            action(Printconfirmationwithoutprice)
            {
                ApplicationArea = basic, suite;
                Caption = 'Send order confirmation without prices';
                Image = Print;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Category8;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader.SetRange("Document Type", Rec."Document Type");
                    SalesHeader.SetRange("No.", REC."No.");
                    Report.RunModal(Report::SalesOrderWithoutPriceStanglag, true, false, SalesHeader);
                end;
            }
        }

        // 810 - warehouse shipment
        //631
        modify("Create &Warehouse Shipment")
        {
            trigger OnbeforeAction()
            var
                SalesHeaderRRCGCI: Record "Sales Header";
                SalesLineRRCGCI: Record "Sales Line";
            begin
                SalesHeaderRRCGCI.SetRange(RunFromHeaderRRCGCI, true);
                SalesHeaderRRCGCI.SetFilter("No.", '<>%1', Rec."No.");
                if SalesHeaderRRCGCI.FindSet() then
                    repeat
                        SalesHeaderRRCGCI.RunFromHeaderRRCGCI := false;
                        SalesHeaderRRCGCI.Modify();
                    until SalesHeaderRRCGCI.Next() = 0;
                SalesLineRRCGCI.Reset();
                SalesLineRRCGCI.SetRange(HasWHShipmentRRCGCI, true);
                if SalesLineRRCGCI.FindSet() then
                    repeat

                        SalesLineRRCGCI.HasWHShipmentRRCGCI := false;
                        SalesLineRRCGCI.Modify();
                    until SalesLineRRCGCI.Next() = 0;
                if not Rec.RunFromHeaderRRCGCI then begin
                    Rec.RunFromHeaderRRCGCI := true;
                    Rec.Modify();
                    CurrPage.Update(false);
                end;
            end;
        }
        //631
        // 810 - warehouse shipment
        //805
        addfirst("O&rder")
        {
            action(ChangeLog)
            {
                ApplicationArea = All;
                Image = ChangeLog;
                Caption = 'Change Log';
                Promoted = true;
                PromotedCategory = Process;
                // Enabled = rec."No." <> '';
                trigger OnAction()
                var
                    GenFunc: Codeunit "RRCG LOG Generic Function";
                begin
                    GenFunc.OpenChangeLog(36, 37, rec."No.");
                end;
            }
        }
        //805
        //1154
        addlast(reporting)
        {
            action(PowerBiReport)
            {
                ApplicationArea = All;
                Image = PowerBI;
                Caption = 'Power BI Report';
                //RunObject = page PowerBIReportRRCGCI;
                trigger OnAction()
                var
                    salesheader: Record "Sales Header";
                begin
                    salesheader.SetRange("Document Type", salesheader."Document Type"::Order);
                    salesheader.SetRange("No.", Rec."No.");
                    Page.RunModal(Page::PowerBIReportRRCGCI, salesheader);
                end;
            }
        }
        //1154
    }
    trigger OnOpenPage()
    begin
        Rec.SetCurrentKey("Document Type", "No.");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    var
        SalesLine: Record "Sales Line";
    begin
        //635 Verkaufsaufträge - neue Spalte "Betrag, Rest was von diesem Auftrag noch offen ist"
        NotInvoiceAmount := 0;
        SalesLine.SetRange("Document No.", Rec."No.");
        If SalesLine.FindSet() then
            repeat
                NotInvoiceAmount += ((SalesLine.Quantity - SalesLine."Quantity Shipped") * SalesLine."Unit Price") - SalesLine."Line Discount Amount";
            until SalesLine.Next() = 0;
        //635 Verkaufsaufträge - neue Spalte "Betrag, Rest was von diesem Auftrag noch offen ist"
    end;
    //75 Change sorting on SO list globally

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;

    var

        NotInvoiceAmount: Decimal;
}
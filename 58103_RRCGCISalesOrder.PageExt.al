pageextension 58103 RRCGCISalesOrder extends "Sales Order"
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
        //737 commit
        addafter("External Document No.")
        {
            field(selltoPhoneNo; Rec."Sell-to Phone No.")
            {
                Caption = 'Phone No.';
                ApplicationArea = all;
                Editable = false;
                ExtendedDatatype = PhoneNo;
            }
        }
        modify("Sell-to Phone No.")
        {
            Visible = false;
        }
        //737 commit
        //736
        addafter("Ship-to Contact")
        {

        }
        //736
        //169 Year / CW > change date of "promised delivery date"
        modify("Promised Delivery Date")
        {
            ApplicationArea = all;
        }
        //169 Year / CW > change date of "promised delivery date"
        addafter(Status)
        {
            field("Last Email Sent DateTime"; Rec."Last Email Sent DateTime")
            {
                ApplicationArea = all;
            }
            // 37 Show "last email sent" on SO/PO
            field("Last Email Sent By"; Rec."Last Email Sent By")
            {
                ApplicationArea = all;
            }
            // 37 Show "last email sent" on SO/PO
            field("Release DateTime"; Rec."Release DateTime")
            {
                ApplicationArea = all;
            }
            // 36 Show "Release" date for SO/PO

            //444 Zweites Feld "Freigegeben am" anlegen
            field(ApprovedbyCustomer; Rec.ApprovedbyCustomer)
            {
                ApplicationArea = all;
            }
            //444 Zweites Feld "Freigegeben am" anlegen
        }
        //87 Date picker - Show Calendar week
        addbefore("Document Date")
        {
            field(YearRRCGCI; Rec.YearRRCGCI)
            {
                ApplicationArea = all;
            }
            field(WeekRRCGCI; Rec.WeekRRCGCI)
            {
                ApplicationArea = all;
            }
        }
        //87 Date picker - Show Calendar week

        addafter("Requested Delivery Date")
        {
            field("RRCG CI Expt. Delivery Time"; Rec."RRCG CI Expt. Delivery Time")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Expt. Delivery Time', DEU = 'vssl. Lieferzeit';
            }
        }
        addafter("Salesperson Code")
        {
            //1406 ++
            field("RRCG CI Salespeople Name"; Rec."RRCG CI Salespeople Name")
            {
                ApplicationArea = all;
            }
            //1406 --
            /*
            field("RRCG CI Tech. Consultant Code"; Rec."RRCG CI Tech. Consultant Code")
            {
                //CaptionML = ENU = 'Technical Consultant Code', DEU = 'Technischer Berater code';
                ApplicationArea = all;
            }
            */
            field("RRCG CI Tech. Consultant Name"; REc."RRCG CI Tech. Consultant Name")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Technical Consultant', DEU = 'Technischer Berater';
            }
        }

        movebefore(SalesLines; "Shipping and Billing")

        addafter("Payment Terms Code")
        {
            field("RRCG CI Payment Term Desc."; Rec."RRCG CI Payment Term Desc.")
            {
                ApplicationArea = All;
                Importance = Promoted;
                //CaptionML = ENU = 'Payment Term Description', DEU = 'Beschreibung der Zahlungsbedingungen';
            }
        }
        //96 SO: set custom Ship-To address as default commit
        addlast("Shipping and Billing")
        {
            group("GoodRecGp")
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("RRCG CI Goods Receiver"; Rec."RRCG CI Goods Receiver")
                {
                    ApplicationArea = All;
                    TableRelation = "Dimension Value".Name where("Dimension Code" = field("RRCG CI Dim. Goods Receiver"), Blocked = const(false), "Dimension Value Type" = const(Standard));
                    //CaptionML = ENU = 'Receiver of Goods', DEU = 'Warenempfänger';
                }
            }
        }
        //96 SO: set custom Ship-To address as default commit

        addafter("Payment Method Code")
        {
            field("RRCG CI Payment Method Desc."; Rec."RRCG CI Payment Method Desc.")
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
        }
        modify("Payment Terms Code")
        {
            Visible = false;
        }
        modify("Payment Method Code")
        {
            Visible = false;
        }
        modify("Salesperson Code")
        {
            Visible = false;
        }
        modify("Assigned User ID")
        {
            Caption = 'Assigned User ID';
        }
        modify(ShippingOptions)
        {
            trigger OnAfterValidate()
            begin
                if CurrPage.ShipToOptions = CurrPage.ShipToOptions::"Custom Address" then begin
                    rec.CalcFields("RRCG CI Dim. Goods Receiver");
                end;
            end;
        }
        addafter(Control1906127307)
        {
            part(ItemSpecification_Lbl; ItemSpecificationRRCGCI)
            {
                Caption = 'Item Specification';
                ApplicationArea = all;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
            }
            //838
            part(AddOnChargesRRCGCI; AddOnChargesRRCGCI)
            {
                Caption = 'Add on charges';
                ApplicationArea = all;
                Provider = SalesLines;
                SubPageLink = No = field("No.");
            }
            //838
        }
        addafter("Assigned User ID")
        {
            field(AssignedUserIDNameRRCGCI; Rec.AssignedUserIDNameRRCGCI)
            {
                ApplicationArea = all;
            }
        }

        addlast(General)
        {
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
        }
        //1154
        addbefore(SalesLines)
        {
            part("Power BI Embedded Report Part"; "Power BI Embedded Report Part")
            {
                ApplicationArea = all;
            }
        }
        //1154
        //1413 ++
        modify("Ship-to Phone No.")
        {
            Visible = true;
            ApplicationArea = all;
            Caption = 'Ship-to Phone No.';
        }
        addafter("Ship-to Phone No.")
        {
            field(phoneNO; Rec.phoneNO)
            {
                ApplicationArea = all;
            }
            field(phoneNO2; Rec.phoneNO2)
            {
                ApplicationArea = all;
                ExtendedDatatype = PhoneNo;
                Editable = false;
            }
        }
        //1413 -- 13-05-2025
    }

    actions
    {
        //805 sumit 13-05-2025 ++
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
        //1306 ++
        addafter(CDOOpenEMail)
        {
            action(Dimension1update)
            {
                Caption = 'Dimension 1 update';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    if DimensionCodeRRCGCIRec.FindFirst() then;
                    DimensionCodeRRCGCIRec.TestField(DimensionCode);
                    UpdateDimension1(DimensionCodeRRCGCIRec.DimensionCode, 1);
                    Rec.CDOOpenEMail();//150525
                end;
            }
            action(Dimension2update)
            {
                Caption = 'Dimension 2 update';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    if DimensionCodeRRCGCIRec.FindFirst() then;
                    DimensionCodeRRCGCIRec.TestField(DimensionCode);
                    UpdateDimension1(DimensionCodeRRCGCIRec.DimensionCode, 2);
                    Rec.CDOOpenEMail();//150525
                end;
            }
            action(Dimension3update)
            {
                Caption = 'Dimension 3 update';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    if DimensionCodeRRCGCIRec.FindFirst() then;
                    DimensionCodeRRCGCIRec.TestField(DimensionCode);
                    UpdateDimension1(DimensionCodeRRCGCIRec.DimensionCode, 3);
                    Rec.CDOOpenEMail(); //150525
                end;
            }
        }
        //1306 --
        //805 sumit 13-05-2025 --
        modify(Release)
        {
            trigger OnBeforeAction()
            var
                CustomerRRCGCI: Record Customer;
                VATRegistrationLogRRCGCI: Record "VAT Registration Log";
                SalesAndReceivableSetupRRCGCI: Record "Sales & Receivables Setup";
                SalesLineRRCGCI: Record "Sales Line";
            begin
                //870
                SalesAndReceivableSetupRRCGCI.Get();
                SalesLineRRCGCI.SetRange("Document No.", Rec."No.");
                SalesLineRRCGCI.SetRange("Document Type", Rec."Document Type");
                if SalesLineRRCGCI.FindFirst() then
                    if SalesAndReceivableSetupRRCGCI.AutoAttachRRCGCI then
                        AttachItem(SalesLineRRCGCI);
                //870
                if CustomerRRCGCI.Get(Rec."Sell-to Customer No.") then
                    if CustomerRRCGCI."Gen. Bus. Posting Group" = 'EU' then begin
                        if CustomerRRCGCI."VAT Registration No." = '' then begin
                            Error(VATValidationError);
                        end;
                        VATRegistrationLogRRCGCI.SetRange("VAT Registration No.", CustomerRRCGCI."VAT Registration No.");
                        VATRegistrationLogRRCGCI.SetRange("Account Type", VATRegistrationLogRRCGCI."Account Type"::Customer);
                        VATRegistrationLogRRCGCI.SetRange("Account No.", CustomerRRCGCI."No.");
                        if VATRegistrationLogRRCGCI.FindLast() then
                            if VATRegistrationLogRRCGCI.Status = VATRegistrationLogRRCGCI.Status::Invalid then begin
                                Error(VATValidationError);
                            end;
                    end;
                //965 ++
                rec."Release DateTime" := System.CurrentDateTime;
                rec.Modify();
                //965 --
            end;
        }
        addafter("Print Confirmation")
        {
            action(Printconfirmationwithoutprice)
            {
                ApplicationArea = basic, suite;
                Caption = 'Send order confirmation without prices';
                Image = Print;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Category11;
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
        addafter(SendEmailConfirmation)
        {
            //164 Two send options for SOs
            action(SendPOwithoutprices)
            {
                Caption = 'Send PO without prices';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ReportSelections: Record "Report Selections";
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader.SetRange("No.", Rec."No.");
                    IF SalesHeader.FindFirst() then;
                    ReportSelections.SendEmailToCust(
    58100, SalesHeader, SalesHeader."No.", 'Verkaufsauftrag ohne Preise', TRUE, SalesHeader."Bill-to Customer No.")
                end;
            }
            //164 Two send options for SOs
            //56 SO: Option to send different SO confirmations
            //164 Two send options for SOs
            action(SnedPOS)
            {
                Caption = 'Send POs';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    OutStream: OutStream;
                    TempBlob: Codeunit "Temp Blob";
                    Base64: Codeunit "Base64 Convert";
                    Base64String: Text;
                    InS: InStream;
                    RecordVariant: Variant;
                    EmailBody: Text;
                    EmailObj: Codeunit "Email";
                    EmailMsg: Codeunit "Email Message";
                    UserSetup: Record "User Setup";
                begin
                    SalesHeader.SetRange("No.", Rec."No.");
                    IF SalesHeader.FindFirst() then;
                    RecordVariant := SalesHeader;

                    //Clear(TempBlob);
                    //Clear(InS);
                    //Clear(OutStream);
                    //Base64String := '';
                    //TempBlob.CreateOutStream(OutStream);
                    //Report.SaveAs(Report::SalesOrderStanglagWord, '', ReportFormat::Html, OutStream, GetRecRef(RecordVariant));
                    //Sleep(100);
                    //TempBlob.CreateInStream(InS);
                    //InS.ReadText(EmailBody);

                    EmailBody := 'Sehr geehrte Damen und Herren <br> <br>';
                    if UserSetup.Get(rec."Assigned User ID") then;
                    EmailBody += 'anbei erhalten Sie die Auftragsbestätigung mit der Nr.' + Rec."No." + ' mit der Bitte um Prüfung und Freigabe.' + '</br>' + '</br >' +
                    'Bei Rückfragen stehen wir Ihnen gerne jederzeit zur Verfügung.' + '</br>' + '</br >''Mit freundlichen Grüßen' + '</br>' + '</br >' + UserSetup."User ID" + '</br >' + UserSetup.JobTitleRRCGCI + '</br >' + '</br >';

                    EmailBody += 'Stangl Aktiengesellschaft' + '</br>' + 'Niederndorf 19' + '</br>' + 'D-84478 Waldkraiburg' + '</br>' + 'Fon:' + UserSetup."Phone No." + '</br>' + 'Fax: +49 (0) 8638 9875-25'
                             + '</br>' + '</br>' + 'Mobil:' + UserSetup.MobileNoRRCGCI + '</br>' + 'Internet: www.stanglag.de' + '</br>' + 'Email: ' + UserSetup."E-Mail" + '</br >' + '</br >';

                    EmailBody += 'Vorstände:' + '</br>' + 'Thomas Blendowski' + '</br>' + 'Vertrieb, Produktion' + '</br>' + '</br>' + 'Walter Scheitzeneder' + '</br>' + 'Verwaltung, Finanzen'
                            + '</br>' + '</br>' + 'AR-Vorsitzender: Friedrich Zimmermann' + '</br>' + 'Registergericht: Traunstein HRB 3243 ID-Nr. DE 129 257018' + '</br>' + 'Steuer-Nr. 141/120/70029';

                    Clear(TempBlob);
                    Clear(InS);
                    Clear(OutStream);
                    Base64String := '';
                    TempBlob.CreateOutStream(OutStream);
                    Report.SaveAs(Report::SalesOrderWithPriceStanglag, '', ReportFormat::Pdf, OutStream, GetRecRef(RecordVariant));//958
                    Sleep(100);
                    TempBlob.CreateInStream(InS);
                    Base64String := Base64.ToBase64(InS);

                    EmailMsg.Create(SalesHeader."Sell-to E-Mail", StrSubstNo('%1 - Verkaufsauftrag %2.pdf', CompanyName, Rec."No."), EmailBody);
                    EmailMsg.AddAttachment(StrSubstNo('Verkaufsauftrag %1.pdf', Rec."No."), '', Base64String);

                    Clear(TempBlob);
                    Clear(InS);
                    Clear(OutStream);
                    Base64String := '';
                    TempBlob.CreateOutStream(OutStream);
                    Report.SaveAs(Report::SalesOrderWithoutPriceStanglag, '', ReportFormat::Pdf, OutStream, GetRecRef(RecordVariant));
                    Sleep(100);
                    TempBlob.CreateInStream(InS);
                    Base64String := Base64.ToBase64(InS);
                    EmailMsg.AddAttachment(StrSubstNo('Verkaufsauftrag ohne Preise %1.pdf', Rec."No."), '', Base64String);
                    EmailMsg.SetBodyHTMLFormatted(true);
                    Emailobj.OpenInEditor(EmailMsg);

                    //ReportSelections.SendEmailToCust(
                    //58101, SalesHeader, SalesHeader."No.", 'Sales Order', TRUE, SalesHeader."Bill-to Customer No.")
                end;
            }
            //164 Two send options for SOs
            //276
            /*
            action(Itemllabel)
            {
                Caption = 'Item Label';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ItemLableSO: Report LabelStanglagRRCGSO;
                begin
                    ItemLableSO.PassRecFromSOConfigPage(Rec."No.");
                    ItemLableSO.RunModal();
                end;
            }
            */
            //276
            action(GetPelletSourceDocument)
            {
                Caption = 'Get Pallet Source Document';
                PromotedCategory = Process;
                Promoted = true;
                Image = GetSourceDoc;
                ApplicationArea = all;
                trigger OnAction()
                var
                    GetSourceILESORRCGCI: Page GetSourceILESORRCGCI;
                begin
                    GetSourceILESORRCGCI.PassSalesInvoiceno(Rec."No.");
                    GetSourceILESORRCGCI.LookupMode(true);
                    GetSourceILESORRCGCI.RunModal();
                end;
            }
        }
        //439 aus einer Bemerkung im Verkaufsauftrag soll keine Position mit Nr. werden
        addafter(PostAndNew)
        {
            action(UpdatePosNo)
            {
                Caption = 'Update Pos No.';
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    SalesLine: Record "Sales Line";
                    SalesHeader: Record "Sales Header";
                    i: Integer;
                begin
                    i := 0;
                    Clear(SalesHeader);
                    Clear(SalesLine);
                    SalesHeader.SetRange("No.", SalesLine."Document No.");
                    SalesLine.SetRange("Document No.", Rec."No.");
                    IF SalesLine.FindSet() then
                        repeat
                            IF SalesLine.Quantity > 0 then begin
                                i += 1;
                                SalesLine.PosRRCGCI := i;
                            end else
                                SalesLine.PosRRCGCI := 0;
                            SalesLine.Modify();
                        until SalesLine.Next() = 0;
                end;
            }
        }
        //439 aus einer Bemerkung im Verkaufsauftrag soll keine Position mit Nr. werden

        //631 im Warenausgang nur bestimmte Artikel hinzufügen

        // 810 - warehouse shipment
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
        // 810 - warehouse shipment

        //631 im Warenausgang nur bestimmte Artikel hinzufügen

        //638
        addafter("Print Confirmation")
        {
            /*  action(Pre_Payment)
             {
                 Caption = 'Pre-Payment';
                 Image = Print;
                 Promoted = true;
                 PromotedIsBig = true;
                 PromotedCategory = Category11;
                 //PromotedCategory = New;
                 ApplicationArea = all;
                 trigger OnAction()
                 var
                     SalesInvoiceHeader: Record "Sales Invoice Header";
                 begin
                     SalesInvoiceHeader.SetRange("No.", Rec."Last Prepayment No.");
                     Report.RunModal(Report::PrePaymentStangLAG, true, false, SalesInvoiceHeader);
                 end;
             }
         } //638 */
            //706 ++
            // action(PreviewPre_Payment)
            // {
            //     Caption = 'Preview Pre-Payment';
            //     Image = Print;
            //     Promoted = true;
            //     PromotedIsBig = true;
            //     PromotedCategory = Category11;
            //     //PromotedCategory = New;
            //     ApplicationArea = all;
            //     trigger OnAction()
            //     var
            //         SalesHeader: Record "Sales Header";
            //     begin
            //         SalesHeader.SetRange("No.", Rec."No.");
            //         Report.RunModal(Report::PreviewPrePaymentRRCGI, true, false, SalesHeader);
            //     end;
            // } commented on 27/01/2025 for 706 ticket
            //706 --
        } //638

        //805 Auto Archive Extension merger by Masroor
        modify(Reopen)
        {
            trigger OnBeforeAction()
            var
                CuArchiveRRCGCI: Codeunit ArchiveManagement;
                RecSalesSetupRRCGCI: Record "Sales & Receivables Setup";
            begin
                RecSalesSetupRRCGCI.Get();
                if RecSalesSetupRRCGCI."ARV Archive On Reopen RRCGCI" then begin
                    if RecSalesSetupRRCGCI."ARV Auto Archive No RRCGCI" then begin
                        CuArchiveRRCGCI.ArchSalesDocumentNoConfirm(rec);
                    end else begin
                        CuArchiveRRCGCI.ArchiveSalesDocument(rec);
                    end;
                end;

            end;
        }
    }
    //805 Auto Archive Extension merger by Masroor
    trigger OnAfterGetCurrRecord()
    begin
        //CurrPage.ShipToOptions := ShipToOptions::"Custom Address"; //933
        CurrPage."Power BI Embedded Report Part".PAGE.SetCurrentListSelection(Rec."No."); //1154

    end;

    trigger OnOpenPage()
    begin
        //CurrPage.ShipToOptions := ShipToOptions::"Custom Address"; //933
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        CurrPage.ShipToOptions := ShipToOptions::"Custom Address"; //933
    end;

    local procedure GetRecRef(RecVariant: Variant) RecRef: RecordRef
    begin
        if RecVariant.IsRecordRef() then
            exit(RecVariant);
        if RecVariant.IsRecord() then
            RecRef.GetTable(RecVariant);
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;

    var
        VATValidationError: Label 'The VAT registration Number failed. Please check';

    //870
    local procedure AttachItem(SalesLine: Record "Sales Line")
    var
        SalesLinesNonInventory: Record "Sales Line";
        SalesLinesInventory: Record "Sales Line";
    begin
        SalesLinesNonInventory.SetRange("Document No.", SalesLine."Document No.");
        SalesLinesNonInventory.SetRange("Document Type", SalesLine."Document Type");
        SalesLinesNonInventory.SetFilter(Quantity, '<>0');
        SalesLinesNonInventory.SetFilter(Type, '<>%1', SalesLinesNonInventory.Type::" ");
        SalesLinesNonInventory.SetFilter("Attached to Line No.", '0');
        SalesLinesNonInventory.SetRange(IsInventoryRRCGCI, false);
        if SalesLinesNonInventory.FindSet() then
            repeat
                SalesLinesInventory.SetRange("Document No.", SalesLinesNonInventory."Document No.");
                SalesLinesInventory.SetRange("Document Type", SalesLinesNonInventory."Document Type");
                SalesLinesInventory.SetRange("Line No.", 0, SalesLinesNonInventory."Line No.");
                SalesLinesInventory.SetRange(Type, SalesLinesInventory.Type::Item);
                SalesLinesInventory.SetRange(IsInventoryRRCGCI, true);
                if SalesLinesInventory.FindLast() then begin
                    SalesLinesNonInventory."Attached to Line No." := SalesLinesInventory."Line No.";
                    SalesLinesNonInventory.Modify();
                end;
            until SalesLinesNonInventory.Next() = 0;
    end;
    //870

    //1306 ++
    local procedure UpdateDimension1(DimensionCode: Code[20]; SequenceNo: Integer)
    var
        generalLegSetup: Record "General Ledger Setup";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        DimensionSetEntry: Record "Dimension Set Entry";
        DimMgt: Codeunit DimensionManagement;
        DimSetID_Line: Integer;
        DimensionValue: Record "Dimension Value";
        DefaultDimension: Record "Default Dimension";
        DimensionValueCodeRRCGCIRec: Record DimensionValueCodeRRCGC;
    begin
        if DimensionCode <> '' then begin
            DimensionValueCodeRRCGCIRec.setrange(DocumentNo, DimensionCode);
            DimensionValueCodeRRCGCIRec.SetRange(SequenceNoRRCGCI, SequenceNo);
            if DimensionValueCodeRRCGCIRec.FindFirst() then begin
                DimSetID_Line := 0;
                TempDimensionSetEntry.DELETEALL;
                if rec."Dimension Set ID" <> 0 then begin
                    DimensionSetEntry.Reset();
                    DimensionSetEntry.SetRange("Dimension Set ID", rec."Dimension Set ID");
                    DimensionSetEntry.SetRange("Dimension Code", DimensionCode);
                    DimensionSetEntry.SetRange("Dimension Value Code", DimensionValueCodeRRCGCIRec.DimensionValueRRCGCI);
                    if DimensionSetEntry.IsEmpty then begin
                        DimensionSetEntry.Reset();
                        DimensionSetEntry.SetRange("Dimension Set ID", rec."Dimension Set ID");
                        DimensionSetEntry.setfilter("Dimension Code", '<>%1', DimensionCode);
                        if DimensionSetEntry.FindSet() then
                            repeat
                                TempDimensionSetEntry.INIT;
                                TempDimensionSetEntry.VALIDATE("Dimension Code", DimensionSetEntry."Dimension Code");
                                TempDimensionSetEntry.VALIDATE("Dimension Value Code", DimensionSetEntry."Dimension Value Code");
                                TempDimensionSetEntry.INSERT;
                            until DimensionSetEntry.Next() = 0;
                        TempDimensionSetEntry.INIT;
                        TempDimensionSetEntry.VALIDATE("Dimension Code", DimensionCode);
                        TempDimensionSetEntry.VALIDATE("Dimension Value Code", DimensionValueCodeRRCGCIRec.DimensionValueRRCGCI);
                        TempDimensionSetEntry.INSERT;
                    end else
                        exit;
                end else begin
                    TempDimensionSetEntry.INIT;
                    TempDimensionSetEntry.VALIDATE("Dimension Code", DimensionCode);
                    TempDimensionSetEntry.VALIDATE("Dimension Value Code", DimensionValueCodeRRCGCIRec.DimensionValueRRCGCI);
                    TempDimensionSetEntry.INSERT;
                end;
                DimSetID_Line := DimMgt.GetDimensionSetID(TempDimensionSetEntry);
                DimensionSetEntry.Reset();
                DimensionSetEntry.SetRange("Dimension Set ID", DimSetID_Line);
                if not DimensionSetEntry.FindFirst() then begin
                    TempDimensionSetEntry.Reset();
                    if TempDimensionSetEntry.FindSet() then
                        repeat
                            DimensionSetEntry.Init();
                            DimensionSetEntry.Validate("Dimension Set ID", DimSetID_Line);
                            DimensionSetEntry.Validate("Dimension Code", TempDimensionSetEntry."Dimension Code");
                            DimensionSetEntry.Validate("Dimension Value Code", TempDimensionSetEntry."Dimension Value Code");
                            DimensionSetEntry.INSERT();
                        until TempDimensionSetEntry.Next() = 0;
                end;
                if DimSetID_Line <> 0 then begin
                    Rec.Validate("Dimension Set ID", DimSetID_Line);
                    Rec.Modify();
                end;
            end;
        end;
    end;
    //1306 --

    var
        DimensionCodeRRCGCIRec: Record DimensionCodesRRCG; //1306


}

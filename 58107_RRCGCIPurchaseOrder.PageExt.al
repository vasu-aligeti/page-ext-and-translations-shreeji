pageextension 58107 RRCGCIPurchaseOrder extends "Purchase Order"
{
    layout
    {
        addlast(General)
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
            field(SalesOrderNoRRCGCI; Rec.SalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
            }
            field(PreTextforPO; rec.PreTextforPO)
            {
                ApplicationArea = all;
            }
            field(TechnicalConsultantRRCGCI; Rec.TechnicalConsultantRRCGCI)
            {
                ApplicationArea = all;
            }
            //404 Nachverfolgung von Buchungen im System
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
            }
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System
            //1300 ++
            // field(ExternalDocumentNoRRCGCI; Rec.ExternalDocumentNoRRCGCI)
            // {
            //     ApplicationArea = All;
            // }
            //1300 --
        }

        addafter("Purchaser Code")
        {
            field("RRCG CI Purchaser Name"; Rec."RRCG CI Purchaser Name")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Purchaser Name', DEU = 'Einkäufer';
                Editable = false;
            }
        }

        addafter("Payment Method Code")
        {
            field("RRCG CI Payment Method Desc."; Rec."RRCG CI Payment Method Desc.")
            {
                ApplicationArea = all;
            }
        }

        addafter("Payment Terms Code")
        {
            field("RRCG CI Payment Term Desc."; Rec."RRCG CI Payment Term Desc.")
            {
                ApplicationArea = all;
            }
        }

        modify("Assigned User ID")
        {
            Caption = 'Assigned User ID';
        }
        modify("Payment Method Code")
        {
            Visible = false;
        }
        modify("Payment Terms Code")
        {
            Visible = false;
        }
        //356 Bring the same "Item specifications" info box from SO to Purchase Order
        addafter(Control3)
        {
            part(ItemSpecification; ItemSpecificationRRCGCI)
            {
                Caption = 'Item Specification';
                ApplicationArea = all;
                Provider = PurchLines;
                SubPageLink = "No." = FIELD("No.");
            }
        }
        //356 Bring the same "Item specifications" info box from SO to Purchase Order
    }
    actions
    {
        //805 Auto Archive Extension merger by Masroor

        modify(Reopen)
        {
            trigger OnBeforeAction()
            var
                CuArchiveRRCGCI: Codeunit ArchiveManagement;
                RecPurchSetupRRCGCI: Record "Purchases & Payables Setup";
            begin
                RecPurchSetupRRCGCI.Get();
                if RecPurchSetupRRCGCI."ARV Archive On Reopen RRCGCI" then begin
                    if RecPurchSetupRRCGCI."ARV Auto Archive No RRCGCI" then begin
                        CuArchiveRRCGCI.ArchPurchDocumentNoConfirm(rec);
                    end else begin
                        CuArchiveRRCGCI.ArchivePurchDocument(Rec);
                    end;
                end;

            end;
        }
        addlast("O&rder")
        {
            action(ChangeLog)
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
    }
    //805 Auto Archive Extension merger by Masroor


    trigger OnOpenPage()
    begin
        /*
                UserSetup.SetRange("User ID", UserId);
                If UserSetup.FindFirst() then;

                IF UserSetup."Vendor No. for Purchase Filter" <> '' then begin
                    if StrLen(UserSetup."Vendor No. for Purchase Filter") > 20 then begin
                        Rec.FilterGroup(1);
                        Rec.Reset();
                        Rec.FilterGroup(0);
                    end else begin
                        If not Vendor.get(UserSetup."Vendor No. for Purchase Filter") then begin
                            Rec.FilterGroup(1);
                            Rec.Reset();
                            Rec.FilterGroup(0);
                        end;
                    end;
                end;
        */
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}
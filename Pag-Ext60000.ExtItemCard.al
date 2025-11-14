pageextension 60000 "Ext_Item Card" extends "Item Card"
{
    actions
    {
        addlast(processing)
        {
            group("Upload Files")
            {
                fileuploadaction("Multiple Files")
                {
                    ApplicationArea = All;
                    AllowMultipleFiles = true;
                    AllowedFileExtensions = '.jpg', '.jpeg';
                    trigger OnAction(Files: List of [FileUpload])
                    var
                        CurrentFile: FileUpload;
                        InStr: InStream;
                        FileName: Text;
                        FileMgt: Codeunit "File Management";

                    begin
                        FileName := '';
                        foreach CurrentFile in Files do begin
                            CurrentFile.CreateInStream(InStr, TextEncoding::MSDos);
                            FileName += FileMgt.GetFileNameWithoutExtension(CurrentFile.FileName) + ',';
                        end;
                        Message(FileName);
                    end;
                }
                fileuploadaction("Single Files")
                {
                    ApplicationArea = All;
                    AllowMultipleFiles = false;
                    AllowedFileExtensions = '.jpg', '.jpeg';
                    trigger OnAction(Files: List of [FileUpload])
                    var
                        CurrentFile: FileUpload;
                        InStr: InStream;
                        FileName: Text;
                        FileMgt: Codeunit "File Management";

                    begin
                        FileName := '';
                        foreach CurrentFile in Files do begin
                            CurrentFile.CreateInStream(InStr, TextEncoding::MSDos);
                            FileName += FileMgt.GetFileNameWithoutExtension(CurrentFile.FileName) + ',';
                        end;
                        Message(FileName);
                    end;
                }
            }
        }
    }
}

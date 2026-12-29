public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocCreateArgs: Hashable, Sendable, JSON.Coded {
        public var importFormat: Dropbox.PaperImportFormat
        public var parentFolderId: String?

        public init(importFormat: Dropbox.PaperImportFormat, parentFolderId: String? = nil) {
            self.importFormat = importFormat
            self.parentFolderId = parentFolderId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocExport: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var exportFormat: Dropbox.PaperExportFormat
        public var includeComments: Bool?

        public init(docId: String, exportFormat: Dropbox.PaperExportFormat, includeComments: Bool? = nil) {
            self.docId = docId
            self.exportFormat = exportFormat
            self.includeComments = includeComments
        }
    }
}

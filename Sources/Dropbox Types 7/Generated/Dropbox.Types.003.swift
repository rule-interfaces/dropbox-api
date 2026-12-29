public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperCreateArg: Hashable, Sendable, JSON.Coded {
        public var importFormat: Dropbox.FilesImportFormat
        public var path: String

        public init(importFormat: Dropbox.FilesImportFormat, path: String) {
            self.importFormat = importFormat
            self.path = path
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperUpdateArg: Hashable, Sendable, JSON.Coded {
        public var docUpdatePolicy: Dropbox.FilesPaperDocUpdatePolicy
        public var importFormat: Dropbox.FilesImportFormat
        public var path: String
        public var paperRevision: Int64?

        public init(docUpdatePolicy: Dropbox.FilesPaperDocUpdatePolicy, importFormat: Dropbox.FilesImportFormat, path: String, paperRevision: Int64? = nil) {
            self.docUpdatePolicy = docUpdatePolicy
            self.importFormat = importFormat
            self.path = path
            self.paperRevision = paperRevision
        }
    }
}

public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocCreateUpdateResult: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var revision: Int64
        public var title: String

        public init(docId: String, revision: Int64, title: String) {
            self.docId = docId
            self.revision = revision
            self.title = title
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocExportResult: Hashable, Sendable, JSON.Coded {
        public var mimeType: String
        public var owner: String
        public var revision: Int64
        public var title: String

        public init(mimeType: String, owner: String, revision: Int64, title: String) {
            self.mimeType = mimeType
            self.owner = owner
            self.revision = revision
            self.title = title
        }
    }
}

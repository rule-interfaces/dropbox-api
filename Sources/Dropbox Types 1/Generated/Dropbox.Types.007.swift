public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperCreateResult: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var paperRevision: Int64
        public var resultPath: String
        public var url: String

        public init(fileId: String, paperRevision: Int64, resultPath: String, url: String) {
            self.fileId = fileId
            self.paperRevision = paperRevision
            self.resultPath = resultPath
            self.url = url
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperUpdateResult: Hashable, Sendable, JSON.Coded {
        public var paperRevision: Int64

        public init(paperRevision: Int64) {
            self.paperRevision = paperRevision
        }
    }
}

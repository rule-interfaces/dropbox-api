public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesExportMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var size: UInt64
        public var exportHash: String?
        public var paperRevision: Int64?

        public init(name: String, size: UInt64, exportHash: String? = nil, paperRevision: Int64? = nil) {
            self.name = name
            self.size = size
            self.exportHash = exportHash
            self.paperRevision = paperRevision
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMinimalFileLinkMetadata: Hashable, Sendable, JSON.Coded {
        public var rev: String
        public var url: String
        public var id: String?
        public var path: String?

        public init(rev: String, url: String, id: String? = nil, path: String? = nil) {
            self.rev = rev
            self.url = url
            self.id = id
            self.path = path
        }
    }
}

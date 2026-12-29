public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationPath: Hashable, Sendable, JSON.Coded {
        public var fromPath: String
        public var toPath: String

        public init(fromPath: String, toPath: String) {
            self.fromPath = fromPath
            self.toPath = toPath
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var parentRev: String?

        public init(path: String, parentRev: String? = nil) {
            self.path = path
            self.parentRev = parentRev
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDownloadArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var rev: String?

        public init(path: String, rev: String? = nil) {
            self.path = path
            self.rev = rev
        }
    }
}

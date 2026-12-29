public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDownloadZipArg: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesExportArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var exportFormat: String?

        public init(path: String, exportFormat: String? = nil) {
            self.path = path
            self.exportFormat = exportFormat
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileArg: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

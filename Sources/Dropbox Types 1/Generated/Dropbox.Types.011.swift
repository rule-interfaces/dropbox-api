public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPreviewArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var rev: String?

        public init(path: String, rev: String? = nil) {
            self.path = path
            self.rev = rev
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetTemporaryUploadLinkResult: Hashable, Sendable, JSON.Coded {
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSharedLink: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var password: String?

        public init(url: String, password: String? = nil) {
            self.url = url
            self.password = password
        }
    }
}

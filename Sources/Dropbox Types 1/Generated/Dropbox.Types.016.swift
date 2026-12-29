public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetSharedLinksArg: Hashable, Sendable, JSON.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListSharedLinksArg: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var directOnly: Bool?
        public var path: String?

        public init(cursor: String? = nil, directOnly: Bool? = nil, path: String? = nil) {
            self.cursor = cursor
            self.directOnly = directOnly
            self.path = path
        }
    }
}

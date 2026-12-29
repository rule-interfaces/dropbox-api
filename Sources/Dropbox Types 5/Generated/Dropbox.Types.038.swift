public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSharingAllowlistListResponse: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var emails: [String]
        public var cursor: String?
        public var hasMore: Bool?

        public init(domains: [String], emails: [String], cursor: String? = nil, hasMore: Bool? = nil) {
            self.domains = domains
            self.emails = emails
            self.cursor = cursor
            self.hasMore = hasMore
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSharingAllowlistRemoveArgs: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var emails: [String]?

        public init(domains: [String]? = nil, emails: [String]? = nil) {
            self.domains = domains
            self.emails = emails
        }
    }
}

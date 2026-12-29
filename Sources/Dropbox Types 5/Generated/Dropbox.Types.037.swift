public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSharingAllowlistAddArgs: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var emails: [String]?

        public init(domains: [String]? = nil, emails: [String]? = nil) {
            self.domains = domains
            self.emails = emails
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSharingAllowlistListArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}

public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserCustomQuotaArg: Hashable, Sendable, JSON.Coded {
        public var quotaGb: UInt32
        public var user: Dropbox.TeamUserSelectorArg

        public init(quotaGb: UInt32, user: Dropbox.TeamUserSelectorArg) {
            self.quotaGb = quotaGb
            self.user = user
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserSecondaryEmailsArg: Hashable, Sendable, JSON.Coded {
        public var secondaryEmails: [String]
        public var user: Dropbox.TeamUserSelectorArg

        public init(secondaryEmails: [String], user: Dropbox.TeamUserSelectorArg) {
            self.secondaryEmails = secondaryEmails
            self.user = user
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAddSecondaryEmailsResult: Hashable, Sendable, JSON.Coded {
        public var results: [Dropbox.TeamUserAddResult]

        public init(results: [Dropbox.TeamUserAddResult]) {
            self.results = results
        }
    }
}

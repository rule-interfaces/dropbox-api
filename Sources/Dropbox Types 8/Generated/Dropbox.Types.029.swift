public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsListResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var groups: [Dropbox.TeamCommonGroupSummary]
        public var hasMore: Bool

        public init(cursor: String, groups: [Dropbox.TeamCommonGroupSummary], hasMore: Bool) {
            self.cursor = cursor
            self.groups = groups
            self.hasMore = hasMore
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldsListHeldRevisionResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.TeamLegalHoldHeldRevisionMetadata]
        public var hasMore: Bool
        public var cursor: String?

        public init(entries: [Dropbox.TeamLegalHoldHeldRevisionMetadata], hasMore: Bool, cursor: String? = nil) {
            self.entries = entries
            self.hasMore = hasMore
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldsListPoliciesResult: Hashable, Sendable, JSON.Coded {
        public var policies: [Dropbox.TeamLegalHoldPolicy]

        public init(policies: [Dropbox.TeamLegalHoldPolicy]) {
            self.policies = policies
        }
    }
}

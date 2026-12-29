public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldsListPoliciesArg: Hashable, Sendable, JSON.Coded {
        public var includeReleased: Bool?

        public init(includeReleased: Bool? = nil) {
            self.includeReleased = includeReleased
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListMembersAppsArg: Hashable, Sendable, JSON.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListTeamAppsArg: Hashable, Sendable, JSON.Coded {
        public var cursor: String?

        public init(cursor: String? = nil) {
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamExcludedUsersListArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}

public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersDeactivateArg: Hashable, Sendable, JSON.Coded {
        public var user: Dropbox.TeamUserSelectorArg
        public var wipeData: Bool?

        public init(user: Dropbox.TeamUserSelectorArg, wipeData: Bool? = nil) {
            self.user = user
            self.wipeData = wipeData
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNamespacesNamespaceMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespaceId: String
        public var namespaceType: Dropbox.TeamNamespacesNamespaceType
        public var quotaLimit: Int64?
        public var teamMemberId: String?

        public init(name: String, namespaceId: String, namespaceType: Dropbox.TeamNamespacesNamespaceType, quotaLimit: Int64? = nil, teamMemberId: String? = nil) {
            self.name = name
            self.namespaceId = namespaceId
            self.namespaceType = namespaceType
            self.quotaLimit = quotaLimit
            self.teamMemberId = teamMemberId
        }
    }
}

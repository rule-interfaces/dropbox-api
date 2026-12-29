public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeaturesGetValuesBatchResult: Hashable, Sendable, JSON.Coded {
        public var values: [Dropbox.TeamFeatureValue]

        public init(values: [Dropbox.TeamFeatureValue]) {
            self.values = values
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberAccess: Hashable, Sendable, JSON.Coded {
        public var accessType: Dropbox.TeamGroupAccessType
        public var user: Dropbox.TeamUserSelectorArg

        public init(accessType: Dropbox.TeamGroupAccessType, user: Dropbox.TeamUserSelectorArg) {
            self.accessType = accessType
            self.user = user
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupMembersChangeResult: Hashable, Sendable, JSON.Coded {
        public var asyncJobId: String
        public var groupInfo: Dropbox.TeamGroupFullInfo

        public init(asyncJobId: String, groupInfo: Dropbox.TeamGroupFullInfo) {
            self.asyncJobId = asyncJobId
            self.groupInfo = groupInfo
        }
    }
}

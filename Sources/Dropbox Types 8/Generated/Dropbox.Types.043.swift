public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersSetPermissionsResult: Hashable, Sendable, JSON.Coded {
        public var role: Dropbox.TeamAdminTier
        public var teamMemberId: String

        public init(role: Dropbox.TeamAdminTier, teamMemberId: String) {
            self.role = role
            self.teamMemberId = teamMemberId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchTarget: Hashable, Sendable, JSON.Coded {
        public var clientItemId: String
        public var suspendArg: Dropbox.TeamMembersDeactivateArg

        public init(clientItemId: String, suspendArg: Dropbox.TeamMembersDeactivateArg) {
            self.clientItemId = clientItemId
            self.suspendArg = suspendArg
        }
    }
}

public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamExcludedUsersUpdateArg: Hashable, Sendable, JSON.Coded {
        public var users: [Dropbox.TeamUserSelectorArg]?

        public init(users: [Dropbox.TeamUserSelectorArg]? = nil) {
            self.users = users
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamExcludedUsersUpdateResult: Hashable, Sendable, JSON.Coded {
        public var status: Dropbox.TeamExcludedUsersUpdateStatus

        public init(status: Dropbox.TeamExcludedUsersUpdateStatus) {
            self.status = status
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersGetAvailableTeamMemberRolesResult: Hashable, Sendable, JSON.Coded {
        public var roles: [Dropbox.TeamTeamMemberRole]

        public init(roles: [Dropbox.TeamTeamMemberRole]) {
            self.roles = roles
        }
    }
}

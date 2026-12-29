public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListMemberAppsResult: Hashable, Sendable, JSON.Coded {
        public var linkedApiApps: [Dropbox.TeamApiApp]

        public init(linkedApiApps: [Dropbox.TeamApiApp]) {
            self.linkedApiApps = linkedApiApps
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeLinkedApiAppArg: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var teamMemberId: String
        public var keepAppFolder: Bool?

        public init(appId: String, teamMemberId: String, keepAppFolder: Bool? = nil) {
            self.appId = appId
            self.teamMemberId = teamMemberId
            self.keepAppFolder = keepAppFolder
        }
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersSetPermissions2Result: Hashable, Sendable, JSON.Coded {
        public var teamMemberId: String
        public var roles: [Dropbox.TeamTeamMemberRole]?

        public init(teamMemberId: String, roles: [Dropbox.TeamTeamMemberRole]? = nil) {
            self.teamMemberId = teamMemberId
            self.roles = roles
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsGetDevicesReport: Hashable, Sendable, JSON.Coded {
        public var startDate: String
        @Named("active_1_day")
        public var active1Day: Dropbox.TeamReportsDevicesActive
        @Named("active_28_day")
        public var active28Day: Dropbox.TeamReportsDevicesActive
        @Named("active_7_day")
        public var active7Day: Dropbox.TeamReportsDevicesActive

        public init(startDate: String, active1Day: Dropbox.TeamReportsDevicesActive, active28Day: Dropbox.TeamReportsDevicesActive, active7Day: Dropbox.TeamReportsDevicesActive) {
            self.startDate = startDate
            self.active1Day = active1Day
            self.active28Day = active28Day
            self.active7Day = active7Day
        }
    }
}

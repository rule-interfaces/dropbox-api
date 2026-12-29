public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingTeamMemberInfo: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var teamInfo: Dropbox.SharingTeamInfo
        public var memberId: String?

        public init(displayName: String, teamInfo: Dropbox.SharingTeamInfo, memberId: String? = nil) {
            self.displayName = displayName
            self.teamInfo = teamInfo
            self.memberId = memberId
        }
    }
}

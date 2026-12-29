public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersInfo: Hashable, Sendable, JSON.Coded {
        public var permanentlyDeletedUsers: UInt64
        public var teamMemberIds: [String]

        public init(permanentlyDeletedUsers: UInt64, teamMemberIds: [String]) {
            self.permanentlyDeletedUsers = permanentlyDeletedUsers
            self.teamMemberIds = teamMemberIds
        }
    }
}

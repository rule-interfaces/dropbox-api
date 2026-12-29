public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsGetMembershipReport: Hashable, Sendable, JSON.Coded {
        public var startDate: String
        public var licenses: [UInt64?]
        public var membersJoined: [UInt64?]
        public var pendingInvites: [UInt64?]
        public var suspendedMembers: [UInt64?]
        public var teamSize: [UInt64?]

        public init(startDate: String, licenses: [UInt64?], membersJoined: [UInt64?], pendingInvites: [UInt64?], suspendedMembers: [UInt64?], teamSize: [UInt64?]) {
            self.startDate = startDate
            self.licenses = licenses
            self.membersJoined = membersJoined
            self.pendingInvites = pendingInvites
            self.suspendedMembers = suspendedMembers
            self.teamSize = teamSize
        }
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeStatusDetails.Tag
        public var newValue: Dropbox.TeamLogMemberStatus
        public var action: Dropbox.TeamLogActionDetails?
        public var newTeam: String?
        public var previousTeam: String?
        public var previousValue: Dropbox.TeamLogMemberStatus?

        public init(
            newValue: Dropbox.TeamLogMemberStatus,
            action: Dropbox.TeamLogActionDetails? = nil,
            newTeam: String? = nil,
            previousTeam: String? = nil,
            previousValue: Dropbox.TeamLogMemberStatus? = nil
        ) {
            self.newValue = newValue
            self.action = action
            self.newTeam = newTeam
            self.previousTeam = previousTeam
            self.previousValue = previousValue
            self.tag = .memberChangeStatusDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMemberChangeStatusDetails.Tag,
            newValue: Dropbox.TeamLogMemberStatus,
            action: Dropbox.TeamLogActionDetails?,
            newTeam: String?,
            previousTeam: String?,
            previousValue: Dropbox.TeamLogMemberStatus?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.action = action
            self.newTeam = newTeam
            self.previousTeam = previousTeam
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeStatusDetails = "member_change_status_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeMembershipTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails.Tag
        public var newValue: Dropbox.TeamLogTeamMembershipType
        public var prevValue: Dropbox.TeamLogTeamMembershipType

        public init(newValue: Dropbox.TeamLogTeamMembershipType, prevValue: Dropbox.TeamLogTeamMembershipType) {
            self.newValue = newValue
            self.prevValue = prevValue
            self.tag = .memberChangeMembershipTypeDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails.Tag, newValue: Dropbox.TeamLogTeamMembershipType, prevValue: Dropbox.TeamLogTeamMembershipType) {
            self.tag = tag
            self.newValue = newValue
            self.prevValue = prevValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeMembershipTypeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeMembershipTypeDetails = "member_change_membership_type_details"
    }
}

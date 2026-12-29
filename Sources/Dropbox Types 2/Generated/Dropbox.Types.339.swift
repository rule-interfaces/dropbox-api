import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupChangeMemberRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails.Tag
        public var isGroupOwner: Bool

        public init(isGroupOwner: Bool) {
            self.isGroupOwner = isGroupOwner
            self.tag = .groupChangeMemberRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails.Tag, isGroupOwner: Bool) {
            self.tag = tag
            self.isGroupOwner = isGroupOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupChangeMemberRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeMemberRoleDetails = "group_change_member_role_details"
    }
}

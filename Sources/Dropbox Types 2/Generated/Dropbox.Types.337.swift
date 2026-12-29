import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupAddMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupAddMemberDetails.Tag
        public var isGroupOwner: Bool

        public init(isGroupOwner: Bool) {
            self.isGroupOwner = isGroupOwner
            self.tag = .groupAddMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupAddMemberDetails.Tag, isGroupOwner: Bool) {
            self.tag = tag
            self.isGroupOwner = isGroupOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupAddMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupAddMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddMemberDetails = "group_add_member_details"
    }
}

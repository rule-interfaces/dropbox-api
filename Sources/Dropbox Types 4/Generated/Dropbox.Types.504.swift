import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberSendInvitePolicySpecificMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberSendInvitePolicySpecificMembers.Tag

        public init() {
            self.tag = .specificMembers
        }

        private init(tag: Dropbox.TeamLogMemberSendInvitePolicySpecificMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberSendInvitePolicySpecificMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberSendInvitePolicySpecificMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case specificMembers = "specific_members"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupChangeMemberRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupChangeMemberRole.Tag

        public init() {
            self.tag = .groupChangeMemberRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupChangeMemberRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupChangeMemberRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupChangeMemberRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeMemberRole = "group_change_member_role"
    }
}

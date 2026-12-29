import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupAddMember.Tag

        public init() {
            self.tag = .groupAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupAddMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddMember = "group_add_member"
    }
}

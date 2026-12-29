import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupRemoveMember.Tag

        public init() {
            self.tag = .groupRemoveMember
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupRemoveMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupRemoveMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupRemoveMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRemoveMember = "group_remove_member"
    }
}

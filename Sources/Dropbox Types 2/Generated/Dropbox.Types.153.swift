import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupMoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupMoved.Tag

        public init() {
            self.tag = .groupMoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupMoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupMoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupMoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMoved = "group_moved"
    }
}

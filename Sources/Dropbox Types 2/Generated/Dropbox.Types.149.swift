import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupDelete.Tag

        public init() {
            self.tag = .groupDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDelete = "group_delete"
    }
}

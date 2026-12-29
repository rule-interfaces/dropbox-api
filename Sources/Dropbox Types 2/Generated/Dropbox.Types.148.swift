import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupCreate.Tag

        public init() {
            self.tag = .groupCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupCreate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupCreate = "group_create"
    }
}

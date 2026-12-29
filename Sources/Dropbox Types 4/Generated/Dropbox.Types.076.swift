import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionDelete = "protect_action_delete"
    }
}

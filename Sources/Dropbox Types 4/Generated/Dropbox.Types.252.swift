import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePermanentDeleteChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePermanentDeleteChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .permanentDeleteChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePermanentDeleteChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePermanentDeleteChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePermanentDeleteChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permanentDeleteChangePolicy = "permanent_delete_change_policy"
    }
}

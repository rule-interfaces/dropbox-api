import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseTrashed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseTrashed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseTrashed
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseTrashed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseTrashed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseTrashed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseTrashed = "showcase_trashed"
    }
}

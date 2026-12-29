import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseArchived: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseArchived.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseArchived
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseArchived.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseArchived.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseArchived {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseArchived = "showcase_archived"
    }
}

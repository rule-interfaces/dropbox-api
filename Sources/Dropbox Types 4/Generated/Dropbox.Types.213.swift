import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseUntrashedDeprecated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseUntrashedDeprecated
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseUntrashedDeprecated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseUntrashedDeprecated = "showcase_untrashed_deprecated"
    }
}

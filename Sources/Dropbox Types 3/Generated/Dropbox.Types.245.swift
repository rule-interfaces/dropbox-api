import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseUntrashedDeprecated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated.Tag

        public init() {
            self.tag = .showcaseUntrashedDeprecated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseUntrashedDeprecated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseUntrashedDeprecated = "showcase_untrashed_deprecated"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseTrashedDeprecated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated.Tag

        public init() {
            self.tag = .showcaseTrashedDeprecated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseTrashedDeprecated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseTrashedDeprecated = "showcase_trashed_deprecated"
    }
}

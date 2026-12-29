import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseChangeEnabledPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy.Tag

        public init() {
            self.tag = .showcaseChangeEnabledPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseChangeEnabledPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeEnabledPolicy = "showcase_change_enabled_policy"
    }
}

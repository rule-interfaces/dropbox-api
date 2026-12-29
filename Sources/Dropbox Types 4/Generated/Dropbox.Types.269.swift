import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseChangeEnabledPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseChangeEnabledPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeEnabledPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeEnabledPolicy = "showcase_change_enabled_policy"
    }
}

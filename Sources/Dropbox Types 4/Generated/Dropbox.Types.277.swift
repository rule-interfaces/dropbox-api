import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangePolicy = "sso_change_policy"
    }
}

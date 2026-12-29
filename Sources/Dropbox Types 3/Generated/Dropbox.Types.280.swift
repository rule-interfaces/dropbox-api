import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMicrosoftLoginChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy.Tag

        public init() {
            self.tag = .microsoftLoginChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMicrosoftLoginChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftLoginChangePolicy = "microsoft_login_change_policy"
    }
}

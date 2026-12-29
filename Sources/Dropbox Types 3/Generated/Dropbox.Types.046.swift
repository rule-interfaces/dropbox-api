import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSecondaryMailsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged.Tag

        public init() {
            self.tag = .secondaryMailsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSecondaryMailsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryMailsPolicyChanged = "secondary_mails_policy_changed"
    }
}

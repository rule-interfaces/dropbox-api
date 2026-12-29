import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTopLevelContentPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged.Tag

        public init() {
            self.tag = .topLevelContentPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTopLevelContentPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topLevelContentPolicyChanged = "top_level_content_policy_changed"
    }
}

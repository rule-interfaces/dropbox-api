import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPreviewsAiPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged.Tag

        public init() {
            self.tag = .previewsAiPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPreviewsAiPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewsAiPolicyChanged = "previews_ai_policy_changed"
    }
}

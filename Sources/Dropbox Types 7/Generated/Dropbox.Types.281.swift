import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPreviewsAiPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPreviewsAiPolicy
        public var previousValue: Dropbox.TeamLogPreviewsAiPolicy

        public init(newValue: Dropbox.TeamLogPreviewsAiPolicy, previousValue: Dropbox.TeamLogPreviewsAiPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .previewsAiPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogPreviewsAiPolicy, previousValue: Dropbox.TeamLogPreviewsAiPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPreviewsAiPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previewsAiPolicyChangedDetails = "previews_ai_policy_changed_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSuggestionsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogMemberSuggestionsPolicy
        public var previousValue: Dropbox.TeamLogMemberSuggestionsPolicy?

        public init(newValue: Dropbox.TeamLogMemberSuggestionsPolicy, previousValue: Dropbox.TeamLogMemberSuggestionsPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSuggestionsChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogMemberSuggestionsPolicy,
            previousValue: Dropbox.TeamLogMemberSuggestionsPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSuggestionsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSuggestionsChangePolicyDetails = "member_suggestions_change_policy_details"
    }
}

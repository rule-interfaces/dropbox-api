import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesPaperEnabledPolicy
        public var previousValue: Dropbox.TeamPoliciesPaperEnabledPolicy?

        public init(newValue: Dropbox.TeamPoliciesPaperEnabledPolicy, previousValue: Dropbox.TeamPoliciesPaperEnabledPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperChangePolicyDetails.Tag, newValue: Dropbox.TeamPoliciesPaperEnabledPolicy, previousValue: Dropbox.TeamPoliciesPaperEnabledPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangePolicyDetails = "paper_change_policy_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesSsoPolicy
        public var previousValue: Dropbox.TeamPoliciesSsoPolicy?

        public init(newValue: Dropbox.TeamPoliciesSsoPolicy, previousValue: Dropbox.TeamPoliciesSsoPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .ssoChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoChangePolicyDetails.Tag, newValue: Dropbox.TeamPoliciesSsoPolicy, previousValue: Dropbox.TeamPoliciesSsoPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangePolicyDetails = "sso_change_policy_details"
    }
}

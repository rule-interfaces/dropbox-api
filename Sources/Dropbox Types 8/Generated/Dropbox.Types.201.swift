import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTwoAccountChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogTwoAccountPolicy
        public var previousValue: Dropbox.TeamLogTwoAccountPolicy?

        public init(newValue: Dropbox.TeamLogTwoAccountPolicy, previousValue: Dropbox.TeamLogTwoAccountPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .twoAccountChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails.Tag, newValue: Dropbox.TeamLogTwoAccountPolicy, previousValue: Dropbox.TeamLogTwoAccountPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTwoAccountChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twoAccountChangePolicyDetails = "two_account_change_policy_details"
    }
}

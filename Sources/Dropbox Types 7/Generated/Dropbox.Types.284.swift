import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsResellerSupportChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogResellerSupportPolicy
        public var previousValue: Dropbox.TeamLogResellerSupportPolicy

        public init(newValue: Dropbox.TeamLogResellerSupportPolicy, previousValue: Dropbox.TeamLogResellerSupportPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .resellerSupportChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails.Tag, newValue: Dropbox.TeamLogResellerSupportPolicy, previousValue: Dropbox.TeamLogResellerSupportPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsResellerSupportChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportChangePolicyDetails = "reseller_support_change_policy_details"
    }
}

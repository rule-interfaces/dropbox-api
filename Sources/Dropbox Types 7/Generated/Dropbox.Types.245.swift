import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesEmmState
        public var previousValue: Dropbox.TeamPoliciesEmmState?

        public init(newValue: Dropbox.TeamPoliciesEmmState, previousValue: Dropbox.TeamPoliciesEmmState? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .emmChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmChangePolicyDetails.Tag, newValue: Dropbox.TeamPoliciesEmmState, previousValue: Dropbox.TeamPoliciesEmmState?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmChangePolicyDetails = "emm_change_policy_details"
    }
}

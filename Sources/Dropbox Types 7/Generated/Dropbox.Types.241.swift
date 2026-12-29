import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails.Tag
        public var newValue: Dropbox.TeamPoliciesRolloutMethod?
        public var previousValue: Dropbox.TeamPoliciesRolloutMethod?

        public init(newValue: Dropbox.TeamPoliciesRolloutMethod? = nil, previousValue: Dropbox.TeamPoliciesRolloutMethod? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .deviceApprovalsChangeOverageActionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails.Tag, newValue: Dropbox.TeamPoliciesRolloutMethod?, previousValue: Dropbox.TeamPoliciesRolloutMethod?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeOverageActionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeOverageActionDetails = "device_approvals_change_overage_action_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogDeviceApprovalsPolicy?
        public var previousValue: Dropbox.TeamLogDeviceApprovalsPolicy?

        public init(newValue: Dropbox.TeamLogDeviceApprovalsPolicy? = nil, previousValue: Dropbox.TeamLogDeviceApprovalsPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .deviceApprovalsChangeDesktopPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails.Tag,
            newValue: Dropbox.TeamLogDeviceApprovalsPolicy?,
            previousValue: Dropbox.TeamLogDeviceApprovalsPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeDesktopPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeDesktopPolicyDetails = "device_approvals_change_desktop_policy_details"
    }
}

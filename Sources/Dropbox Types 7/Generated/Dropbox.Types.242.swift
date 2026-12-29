import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails.Tag
        public var newValue: Dropbox.TeamLogDeviceUnlinkPolicy?
        public var previousValue: Dropbox.TeamLogDeviceUnlinkPolicy?

        public init(newValue: Dropbox.TeamLogDeviceUnlinkPolicy? = nil, previousValue: Dropbox.TeamLogDeviceUnlinkPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .deviceApprovalsChangeUnlinkActionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails.Tag, newValue: Dropbox.TeamLogDeviceUnlinkPolicy?, previousValue: Dropbox.TeamLogDeviceUnlinkPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsChangeUnlinkActionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeUnlinkActionDetails = "device_approvals_change_unlink_action_details"
    }
}

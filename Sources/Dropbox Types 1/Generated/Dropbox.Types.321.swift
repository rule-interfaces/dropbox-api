import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceManagementEnabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails.Tag

        public init() {
            self.tag = .deviceManagementEnabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceManagementEnabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceManagementEnabledDetails = "device_management_enabled_details"
    }
}

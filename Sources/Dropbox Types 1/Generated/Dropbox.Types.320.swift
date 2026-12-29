import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceManagementDisabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails.Tag

        public init() {
            self.tag = .deviceManagementDisabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceManagementDisabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceManagementDisabledDetails = "device_management_disabled_details"
    }
}

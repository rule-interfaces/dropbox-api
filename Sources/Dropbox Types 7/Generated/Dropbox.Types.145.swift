import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails.Tag
        public var numFailures: Int64
        public var displayName: String?
        public var sessionInfo: Dropbox.TeamLogSessionLogInfo?

        public init(numFailures: Int64, displayName: String? = nil, sessionInfo: Dropbox.TeamLogSessionLogInfo? = nil) {
            self.numFailures = numFailures
            self.displayName = displayName
            self.sessionInfo = sessionInfo
            self.tag = .deviceDeleteOnUnlinkFailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails.Tag, numFailures: Int64, displayName: String?, sessionInfo: Dropbox.TeamLogSessionLogInfo?) {
            self.tag = tag
            self.numFailures = numFailures
            self.displayName = displayName
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkFailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceDeleteOnUnlinkFailDetails = "device_delete_on_unlink_fail_details"
    }
}

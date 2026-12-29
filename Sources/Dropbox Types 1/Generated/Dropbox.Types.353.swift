import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceApprovalsAddExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails.Tag

        public init() {
            self.tag = .deviceApprovalsAddExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsAddExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsAddExceptionDetails = "device_approvals_add_exception_details"
    }
}

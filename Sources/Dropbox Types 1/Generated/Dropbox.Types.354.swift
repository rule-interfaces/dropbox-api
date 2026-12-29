import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails.Tag

        public init() {
            self.tag = .deviceApprovalsRemoveExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceApprovalsRemoveExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsRemoveExceptionDetails = "device_approvals_remove_exception_details"
    }
}

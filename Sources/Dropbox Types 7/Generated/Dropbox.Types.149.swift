import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails.Tag
        public var newValue: Dropbox.TeamLogAccountCaptureAvailability
        public var previousValue: Dropbox.TeamLogAccountCaptureAvailability?

        public init(newValue: Dropbox.TeamLogAccountCaptureAvailability, previousValue: Dropbox.TeamLogAccountCaptureAvailability? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .accountCaptureChangeAvailabilityDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails.Tag,
            newValue: Dropbox.TeamLogAccountCaptureAvailability,
            previousValue: Dropbox.TeamLogAccountCaptureAvailability?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureChangeAvailabilityDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureChangeAvailabilityDetails = "account_capture_change_availability_details"
    }
}

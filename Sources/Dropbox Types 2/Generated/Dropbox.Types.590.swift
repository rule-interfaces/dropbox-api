import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountCaptureChangeAvailability: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountCaptureChangeAvailability
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountCaptureChangeAvailability {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureChangeAvailability = "account_capture_change_availability"
    }
}

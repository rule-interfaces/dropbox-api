import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAccountCaptureChangeAvailability: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability.Tag

        public init() {
            self.tag = .accountCaptureChangeAvailability
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureChangeAvailability {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureChangeAvailability = "account_capture_change_availability"
    }
}

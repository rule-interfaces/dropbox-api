import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountCaptureChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountCaptureChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountCaptureChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountCaptureChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountCaptureChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountCaptureChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureChangePolicy = "account_capture_change_policy"
    }
}

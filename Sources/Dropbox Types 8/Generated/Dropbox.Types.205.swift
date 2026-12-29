import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy?
        public var previousValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy?

        public init(newValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy? = nil, previousValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .webSessionsChangeIdleLengthPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails.Tag,
            newValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy?,
            previousValue: Dropbox.TeamLogWebSessionsIdleLengthPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeIdleLengthPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeIdleLengthPolicyDetails = "web_sessions_change_idle_length_policy_details"
    }
}

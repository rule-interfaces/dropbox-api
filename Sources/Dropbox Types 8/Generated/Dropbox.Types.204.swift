import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy?
        public var previousValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy?

        public init(newValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy? = nil, previousValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .webSessionsChangeFixedLengthPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails.Tag,
            newValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy?,
            previousValue: Dropbox.TeamLogWebSessionsFixedLengthPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeFixedLengthPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeFixedLengthPolicyDetails = "web_sessions_change_fixed_length_policy_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMicrosoftLoginChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogMicrosoftLoginPolicy
        public var previousValue: Dropbox.TeamLogMicrosoftLoginPolicy?

        public init(newValue: Dropbox.TeamLogMicrosoftLoginPolicy, previousValue: Dropbox.TeamLogMicrosoftLoginPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .microsoftLoginChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails.Tag, newValue: Dropbox.TeamLogMicrosoftLoginPolicy, previousValue: Dropbox.TeamLogMicrosoftLoginPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMicrosoftLoginChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftLoginChangePolicyDetails = "microsoft_login_change_policy_details"
    }
}

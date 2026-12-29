import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountCaptureChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogAccountCapturePolicy
        public var previousValue: Dropbox.TeamLogAccountCapturePolicy?

        public init(newValue: Dropbox.TeamLogAccountCapturePolicy, previousValue: Dropbox.TeamLogAccountCapturePolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .accountCaptureChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails.Tag, newValue: Dropbox.TeamLogAccountCapturePolicy, previousValue: Dropbox.TeamLogAccountCapturePolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureChangePolicyDetails = "account_capture_change_policy_details"
    }
}

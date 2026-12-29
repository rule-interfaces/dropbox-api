import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogFileRequestsPolicy
        public var previousValue: Dropbox.TeamLogFileRequestsPolicy?

        public init(newValue: Dropbox.TeamLogFileRequestsPolicy, previousValue: Dropbox.TeamLogFileRequestsPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileRequestsChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails.Tag, newValue: Dropbox.TeamLogFileRequestsPolicy, previousValue: Dropbox.TeamLogFileRequestsPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsChangePolicyDetails = "file_requests_change_policy_details"
    }
}

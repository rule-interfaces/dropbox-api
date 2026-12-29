import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileCommentsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogFileCommentsPolicy
        public var previousValue: Dropbox.TeamLogFileCommentsPolicy?

        public init(newValue: Dropbox.TeamLogFileCommentsPolicy, previousValue: Dropbox.TeamLogFileCommentsPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileCommentsChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails.Tag, newValue: Dropbox.TeamLogFileCommentsPolicy, previousValue: Dropbox.TeamLogFileCommentsPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileCommentsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCommentsChangePolicyDetails = "file_comments_change_policy_details"
    }
}

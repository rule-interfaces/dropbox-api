import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeEmailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeEmailDetails.Tag
        public var newValue: String
        public var previousValue: String?

        public init(newValue: String, previousValue: String? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberChangeEmailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberChangeEmailDetails.Tag, newValue: String, previousValue: String?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeEmailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeEmailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeEmailDetails = "member_change_email_details"
    }
}

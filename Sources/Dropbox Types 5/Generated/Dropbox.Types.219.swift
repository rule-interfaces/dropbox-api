import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberAddNameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberAddNameDetails.Tag
        public var newValue: Dropbox.TeamLogUserNameLogInfo

        public init(newValue: Dropbox.TeamLogUserNameLogInfo) {
            self.newValue = newValue
            self.tag = .memberAddNameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberAddNameDetails.Tag, newValue: Dropbox.TeamLogUserNameLogInfo) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberAddNameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberAddNameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddNameDetails = "member_add_name_details"
    }
}

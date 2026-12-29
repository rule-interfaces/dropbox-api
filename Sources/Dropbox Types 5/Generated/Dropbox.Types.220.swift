import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeNameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeNameDetails.Tag
        public var newValue: Dropbox.TeamLogUserNameLogInfo
        public var previousValue: Dropbox.TeamLogUserNameLogInfo?

        public init(newValue: Dropbox.TeamLogUserNameLogInfo, previousValue: Dropbox.TeamLogUserNameLogInfo? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberChangeNameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberChangeNameDetails.Tag, newValue: Dropbox.TeamLogUserNameLogInfo, previousValue: Dropbox.TeamLogUserNameLogInfo?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeNameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeNameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeNameDetails = "member_change_name_details"
    }
}

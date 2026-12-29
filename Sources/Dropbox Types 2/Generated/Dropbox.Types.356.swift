import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberDeleteManualContactsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails.Tag

        public init() {
            self.tag = .memberDeleteManualContactsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberDeleteManualContactsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberDeleteManualContactsDetails = "member_delete_manual_contacts_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails.Tag

        public init() {
            self.tag = .memberPermanentlyDeleteAccountContentsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberPermanentlyDeleteAccountContentsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberPermanentlyDeleteAccountContentsDetails = "member_permanently_delete_account_contents_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberTransferAccountContentsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails.Tag

        public init() {
            self.tag = .memberTransferAccountContentsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberTransferAccountContentsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberTransferAccountContentsDetails = "member_transfer_account_contents_details"
    }
}

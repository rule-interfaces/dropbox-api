import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberTransferAccountContents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberTransferAccountContents.Tag

        public init() {
            self.tag = .memberTransferAccountContents
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberTransferAccountContents.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberTransferAccountContents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberTransferAccountContents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberTransferAccountContents = "member_transfer_account_contents"
    }
}

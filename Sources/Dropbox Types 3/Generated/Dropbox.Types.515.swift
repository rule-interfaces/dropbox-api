import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberPermanentlyDeleteAccountContents: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberPermanentlyDeleteAccountContents
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberPermanentlyDeleteAccountContents {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberPermanentlyDeleteAccountContents = "member_permanently_delete_account_contents"
    }
}

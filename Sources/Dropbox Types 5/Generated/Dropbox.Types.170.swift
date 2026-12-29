import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeLinkedAppErrorMemberNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeLinkedAppErrorMemberNotFound.Tag

        public init() {
            self.tag = .memberNotFound
        }

        private init(tag: Dropbox.TeamRevokeLinkedAppErrorMemberNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamRevokeLinkedAppErrorMemberNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeLinkedAppErrorMemberNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberNotFound = "member_not_found"
    }
}

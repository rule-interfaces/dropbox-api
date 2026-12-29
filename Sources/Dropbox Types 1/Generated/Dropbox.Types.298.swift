import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberActionErrorInvalidMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileMemberActionErrorInvalidMember.Tag

        public init() {
            self.tag = .invalidMember
        }

        private init(tag: Dropbox.SharingFileMemberActionErrorInvalidMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileMemberActionErrorInvalidMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileMemberActionErrorInvalidMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidMember = "invalid_member"
    }
}

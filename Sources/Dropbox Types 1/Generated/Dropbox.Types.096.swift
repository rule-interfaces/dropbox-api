import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberActionMakeOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberActionMakeOwner.Tag

        public init() {
            self.tag = .makeOwner
        }

        private init(tag: Dropbox.SharingMemberActionMakeOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberActionMakeOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberActionMakeOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case makeOwner = "make_owner"
    }
}

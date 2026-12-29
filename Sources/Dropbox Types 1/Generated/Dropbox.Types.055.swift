import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct SharingMemberSelectorEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberSelectorEmail.Tag
        public var email: String?

        public init(email: String? = nil) {
            self.email = email
            self.tag = .email
        }

        private init(tag: Dropbox.SharingMemberSelectorEmail.Tag, email: String?) {
            self.tag = tag
            self.email = email
        }
    }
}

extension Dropbox.SharingMemberSelectorEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberSelectorEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperFolder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

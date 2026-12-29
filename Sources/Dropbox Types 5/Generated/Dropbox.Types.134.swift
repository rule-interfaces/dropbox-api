import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersGetInfoItemV2IdNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersGetInfoItemV2IdNotFound.Tag
        public var idNotFound: String?

        public init(idNotFound: String? = nil) {
            self.idNotFound = idNotFound
            self.tag = .idNotFound
        }

        private init(tag: Dropbox.TeamMembersGetInfoItemV2IdNotFound.Tag, idNotFound: String?) {
            self.tag = tag
            self.idNotFound = idNotFound
        }
    }
}

extension Dropbox.TeamMembersGetInfoItemV2IdNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersGetInfoItemV2IdNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case idNotFound = "id_not_found"
    }
}

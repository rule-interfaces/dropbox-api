import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderGetInfoItemIdNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderGetInfoItemIdNotFound.Tag
        public var idNotFound: String?

        public init(idNotFound: String? = nil) {
            self.idNotFound = idNotFound
            self.tag = .idNotFound
        }

        private init(tag: Dropbox.TeamTeamFolderGetInfoItemIdNotFound.Tag, idNotFound: String?) {
            self.tag = tag
            self.idNotFound = idNotFound
        }
    }
}

extension Dropbox.TeamTeamFolderGetInfoItemIdNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderGetInfoItemIdNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case idNotFound = "id_not_found"
    }
}

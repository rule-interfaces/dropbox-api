import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveFolderMemberErrorTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveFolderMemberErrorTeamFolder.Tag

        public init() {
            self.tag = .teamFolder
        }

        private init(tag: Dropbox.SharingRemoveFolderMemberErrorTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveFolderMemberErrorTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveFolderMemberErrorTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolder = "team_folder"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeThawTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeThawTeamFolder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .thawTeamFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeThawTeamFolder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeThawTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeThawTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thawTeamFolder = "thaw_team_folder"
    }
}

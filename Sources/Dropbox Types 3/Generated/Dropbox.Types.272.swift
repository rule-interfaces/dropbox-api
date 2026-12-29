import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgThawTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgThawTeamFolder.Tag

        public init() {
            self.tag = .thawTeamFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeArgThawTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgThawTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgThawTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thawTeamFolder = "thaw_team_folder"
    }
}

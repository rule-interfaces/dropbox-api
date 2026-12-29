import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeOpenNoteShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeOpenNoteShared.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .openNoteShared
        }

        private init(tag: Dropbox.TeamLogEventTypeOpenNoteShared.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeOpenNoteShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeOpenNoteShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openNoteShared = "open_note_shared"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFreezeTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFreezeTeamFolder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .freezeTeamFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeFreezeTeamFolder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFreezeTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFreezeTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freezeTeamFolder = "freeze_team_folder"
    }
}

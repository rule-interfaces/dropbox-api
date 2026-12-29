import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperExternalViewDefaultTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperExternalViewDefaultTeam
        }

        private init(tag: Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperExternalViewDefaultTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewDefaultTeam = "paper_external_view_default_team"
    }
}

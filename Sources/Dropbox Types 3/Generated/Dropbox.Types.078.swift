import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperExternalViewDefaultTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam.Tag

        public init() {
            self.tag = .paperExternalViewDefaultTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperExternalViewDefaultTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewDefaultTeam = "paper_external_view_default_team"
    }
}

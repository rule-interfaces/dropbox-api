import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppUnlinkTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppUnlinkTeam.Tag

        public init() {
            self.tag = .appUnlinkTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppUnlinkTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppUnlinkTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppUnlinkTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkTeam = "app_unlink_team"
    }
}

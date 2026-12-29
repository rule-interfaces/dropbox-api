import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitNotificationTargetSilent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent.Tag

        public init() {
            self.tag = .silent
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case silent
    }
}

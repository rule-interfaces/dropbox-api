import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitNotificationTargetBoth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth.Tag

        public init() {
            self.tag = .both
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case both
    }
}

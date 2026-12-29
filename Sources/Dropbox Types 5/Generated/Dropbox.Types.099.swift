import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitNotificationTargetAdmins: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins.Tag

        public init() {
            self.tag = .admins
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admins
    }
}

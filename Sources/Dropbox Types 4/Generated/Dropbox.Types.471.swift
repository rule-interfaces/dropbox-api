import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderNotificationTargetAdmins: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderNotificationTargetAdmins.Tag

        public init() {
            self.tag = .admins
        }

        private init(tag: Dropbox.TeamLogTeamFolderNotificationTargetAdmins.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetAdmins.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetAdmins {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admins
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderNotificationTargetBoth: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderNotificationTargetBoth.Tag

        public init() {
            self.tag = .both
        }

        private init(tag: Dropbox.TeamLogTeamFolderNotificationTargetBoth.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetBoth.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetBoth {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case both
    }
}

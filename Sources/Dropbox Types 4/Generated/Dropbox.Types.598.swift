import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders.Tag

        public init() {
            self.tag = .offboardAndRetainTeamFolders
        }

        private init(tag: Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offboardAndRetainTeamFolders = "offboard_and_retain_team_folders"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogInviteMethodAutoApprove: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogInviteMethodAutoApprove.Tag

        public init() {
            self.tag = .autoApprove
        }

        private init(tag: Dropbox.TeamLogInviteMethodAutoApprove.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogInviteMethodAutoApprove.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogInviteMethodAutoApprove {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoApprove = "auto_approve"
    }
}

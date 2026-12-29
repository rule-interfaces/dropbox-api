import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderNotificationTargetSilent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderNotificationTargetSilent.Tag

        public init() {
            self.tag = .silent
        }

        private init(tag: Dropbox.TeamLogTeamFolderNotificationTargetSilent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetSilent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderNotificationTargetSilent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case silent
    }
}

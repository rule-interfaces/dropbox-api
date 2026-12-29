import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppUnlinkUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppUnlinkUser.Tag

        public init() {
            self.tag = .appUnlinkUser
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppUnlinkUser.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppUnlinkUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppUnlinkUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkUser = "app_unlink_user"
    }
}

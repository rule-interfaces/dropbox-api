import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAdminTierUserManagementAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAdminTierUserManagementAdmin.Tag

        public init() {
            self.tag = .userManagementAdmin
        }

        private init(tag: Dropbox.TeamAdminTierUserManagementAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamAdminTierUserManagementAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAdminTierUserManagementAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userManagementAdmin = "user_management_admin"
    }
}

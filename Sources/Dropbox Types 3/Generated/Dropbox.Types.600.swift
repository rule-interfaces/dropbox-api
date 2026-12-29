import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEnterpriseSettingsLocking: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEnterpriseSettingsLocking.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .enterpriseSettingsLocking
        }

        private init(tag: Dropbox.TeamLogEventTypeEnterpriseSettingsLocking.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEnterpriseSettingsLocking.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEnterpriseSettingsLocking {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseSettingsLocking = "enterprise_settings_locking"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGuestAdminChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGuestAdminChangeStatus.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .guestAdminChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeGuestAdminChangeStatus.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGuestAdminChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGuestAdminChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminChangeStatus = "guest_admin_change_status"
    }
}

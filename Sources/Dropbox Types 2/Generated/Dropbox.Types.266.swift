import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGuestAdminChangeStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus.Tag

        public init() {
            self.tag = .guestAdminChangeStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminChangeStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminChangeStatus = "guest_admin_change_status"
    }
}

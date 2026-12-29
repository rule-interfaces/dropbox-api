public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAudienceRestrictingSharedFolder: Hashable, Sendable, JSON.Coded {
        public var audience: Dropbox.SharingLinkAudience
        public var name: String
        public var sharedFolderId: String

        public init(audience: Dropbox.SharingLinkAudience, name: String, sharedFolderId: String) {
            self.audience = audience
            self.name = name
            self.sharedFolderId = sharedFolderId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkPermission: Hashable, Sendable, JSON.Coded {
        public var action: Dropbox.SharingLinkAction
        public var allow: Bool
        public var reason: Dropbox.SharingPermissionDeniedReason?

        public init(action: Dropbox.SharingLinkAction, allow: Bool, reason: Dropbox.SharingPermissionDeniedReason? = nil) {
            self.action = action
            self.allow = allow
            self.reason = reason
        }
    }
}

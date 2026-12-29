public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFilePermission: Hashable, Sendable, JSON.Coded {
        public var action: Dropbox.SharingFileAction
        public var allow: Bool
        public var reason: Dropbox.SharingPermissionDeniedReason?

        public init(action: Dropbox.SharingFileAction, allow: Bool, reason: Dropbox.SharingPermissionDeniedReason? = nil) {
            self.action = action
            self.allow = allow
            self.reason = reason
        }
    }
}

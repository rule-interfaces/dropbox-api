public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeLinkedAppStatus: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var errorType: Dropbox.TeamRevokeLinkedAppError?

        public init(success: Bool, errorType: Dropbox.TeamRevokeLinkedAppError? = nil) {
            self.success = success
            self.errorType = errorType
        }
    }
}

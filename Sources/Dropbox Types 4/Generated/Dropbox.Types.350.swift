import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupEligibilityStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupEligibilityStatusSkip: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip.Tag

        public init() {
            self.tag = .skip
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupEligibilityStatusSkip {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skip
    }
}

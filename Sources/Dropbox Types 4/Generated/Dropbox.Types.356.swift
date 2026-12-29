import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupStatusUnknown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupStatusUnknown.Tag

        public init() {
            self.tag = .unknown
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupStatusUnknown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatusUnknown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupStatusUnknown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

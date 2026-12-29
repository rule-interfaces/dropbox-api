import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupStatusEmpty: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupStatusEmpty.Tag

        public init() {
            self.tag = .empty
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupStatusEmpty.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatusEmpty.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupStatusEmpty {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case empty
    }
}

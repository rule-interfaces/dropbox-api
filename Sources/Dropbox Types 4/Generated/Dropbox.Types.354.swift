import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupStatusDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupStatusDeleted.Tag

        public init() {
            self.tag = .deleted
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupStatusDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatusDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupStatusDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}

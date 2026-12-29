import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupStatusBroken: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupStatusBroken.Tag

        public init() {
            self.tag = .broken
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupStatusBroken.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatusBroken.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupStatusBroken {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case broken
    }
}

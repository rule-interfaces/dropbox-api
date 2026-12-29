import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalDriveBackupStatusCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalDriveBackupStatusCreated.Tag

        public init() {
            self.tag = .created
        }

        private init(tag: Dropbox.TeamLogExternalDriveBackupStatusCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatusCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalDriveBackupStatusCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case created
    }
}

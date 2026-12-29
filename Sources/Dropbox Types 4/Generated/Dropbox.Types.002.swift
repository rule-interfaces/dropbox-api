import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeRansomwareRestoreProcessStarted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ransomwareRestoreProcessStarted
        }

        private init(tag: Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeRansomwareRestoreProcessStarted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareRestoreProcessStarted = "ransomware_restore_process_started"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRansomwareRestoreProcessCompleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted.Tag

        public init() {
            self.tag = .ransomwareRestoreProcessCompleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessCompleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareRestoreProcessCompleted = "ransomware_restore_process_completed"
    }
}

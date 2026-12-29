import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRansomwareRestoreProcessStarted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted.Tag

        public init() {
            self.tag = .ransomwareRestoreProcessStarted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRansomwareRestoreProcessStarted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareRestoreProcessStarted = "ransomware_restore_process_started"
    }
}

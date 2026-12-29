import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRansomwareRestoreProcessStartedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails.Tag
        public var `extension`: String

        public init(extension: String) {
            self.`extension` = `extension`
            self.tag = .ransomwareRestoreProcessStartedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails.Tag, extension: String) {
            self.tag = tag
            self.`extension` = `extension`
        }
    }
}

extension Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRansomwareRestoreProcessStartedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareRestoreProcessStartedDetails = "ransomware_restore_process_started_details"
    }
}

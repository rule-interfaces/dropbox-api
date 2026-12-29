import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashPreviewOptOutStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashPreviewOptOutStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashPreviewOptOutStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashPreviewOptOutStatusChanged = "dash_preview_opt_out_status_changed"
    }
}

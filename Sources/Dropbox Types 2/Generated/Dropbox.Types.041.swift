import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashPreviewOptOutStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged.Tag

        public init() {
            self.tag = .dashPreviewOptOutStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashPreviewOptOutStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashPreviewOptOutStatusChanged = "dash_preview_opt_out_status_changed"
    }
}

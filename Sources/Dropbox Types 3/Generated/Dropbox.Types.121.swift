import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperAdminExportStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperAdminExportStart.Tag

        public init() {
            self.tag = .paperAdminExportStart
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperAdminExportStart.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperAdminExportStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperAdminExportStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperAdminExportStart = "paper_admin_export_start"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLegalHoldsExportRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved.Tag

        public init() {
            self.tag = .legalHoldsExportRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsExportRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportRemoved = "legal_holds_export_removed"
    }
}

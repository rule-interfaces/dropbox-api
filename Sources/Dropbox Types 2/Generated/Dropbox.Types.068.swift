import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLegalHoldsExportCancelled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled.Tag

        public init() {
            self.tag = .legalHoldsExportCancelled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsExportCancelled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportCancelled = "legal_holds_export_cancelled"
    }
}

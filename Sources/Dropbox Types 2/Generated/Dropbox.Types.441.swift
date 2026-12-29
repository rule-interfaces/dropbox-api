import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperAdminExportStartDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails.Tag

        public init() {
            self.tag = .paperAdminExportStartDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperAdminExportStartDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperAdminExportStartDetails = "paper_admin_export_start_details"
    }
}

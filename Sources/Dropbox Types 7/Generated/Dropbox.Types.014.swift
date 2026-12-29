public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocGetMetadataResult: Hashable, Sendable, JSON.Coded {
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var docId: String
        public var lastEditor: String
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var owner: String
        public var revision: Int64
        public var status: Dropbox.PaperPaperDocStatus
        public var title: String

        public init(
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            docId: String,
            lastEditor: String,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            owner: String,
            revision: Int64,
            status: Dropbox.PaperPaperDocStatus,
            title: String
        ) {
            self.createdDate = createdDate
            self.docId = docId
            self.lastEditor = lastEditor
            self.lastUpdatedDate = lastUpdatedDate
            self.owner = owner
            self.revision = revision
            self.status = status
            self.title = title
        }
    }
}

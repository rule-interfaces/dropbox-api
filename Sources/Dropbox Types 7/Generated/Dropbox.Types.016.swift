public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocUpdateArgs: Hashable, Sendable, JSON.Coded {
        public var docId: String
        public var docUpdatePolicy: Dropbox.PaperPaperDocUpdatePolicy
        public var importFormat: Dropbox.PaperImportFormat
        public var revision: Int64

        public init(docId: String, docUpdatePolicy: Dropbox.PaperPaperDocUpdatePolicy, importFormat: Dropbox.PaperImportFormat, revision: Int64) {
            self.docId = docId
            self.docUpdatePolicy = docUpdatePolicy
            self.importFormat = importFormat
            self.revision = revision
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAddMember: Hashable, Sendable, JSON.Coded {
        public var member: Dropbox.SharingMemberSelectorRequest
        public var accessLevel: Dropbox.SharingAccessLevelRequest?

        public init(member: Dropbox.SharingMemberSelectorRequest, accessLevel: Dropbox.SharingAccessLevelRequest? = nil) {
            self.member = member
            self.accessLevel = accessLevel
        }
    }
}

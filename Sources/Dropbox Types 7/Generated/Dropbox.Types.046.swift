public import Coder
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldHeldRevisionMetadata: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String
        public var authorMemberId: String
        public var authorMemberStatus: Dropbox.TeamTeamMemberStatus
        public var contentHash: String
        public var fileType: String
        public var newFilename: String
        public var originalFilePath: String
        public var originalRevisionId: String
        public var serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: UInt64

        public init(
            authorEmail: String,
            authorMemberId: String,
            authorMemberStatus: Dropbox.TeamTeamMemberStatus,
            contentHash: String,
            fileType: String,
            newFilename: String,
            originalFilePath: String,
            originalRevisionId: String,
            serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: UInt64
        ) {
            self.authorEmail = authorEmail
            self.authorMemberId = authorMemberId
            self.authorMemberStatus = authorMemberStatus
            self.contentHash = contentHash
            self.fileType = fileType
            self.newFilename = newFilename
            self.originalFilePath = originalFilePath
            self.originalRevisionId = originalRevisionId
            self.serverModified = serverModified
            self.size = size
        }
    }
}

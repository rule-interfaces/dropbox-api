public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileLockContentSingleUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileLockContentSingleUser.Tag
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lockHolderAccountId: String
        public var lockHolderTeamId: String?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, lockHolderAccountId: String, lockHolderTeamId: String? = nil) {
            self.created = created
            self.lockHolderAccountId = lockHolderAccountId
            self.lockHolderTeamId = lockHolderTeamId
            self.tag = .singleUser
        }

        private init(tag: Dropbox.FilesFileLockContentSingleUser.Tag, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, lockHolderAccountId: String, lockHolderTeamId: String?) {
            self.tag = tag
            self.created = created
            self.lockHolderAccountId = lockHolderAccountId
            self.lockHolderTeamId = lockHolderTeamId
        }
    }
}

extension Dropbox.FilesFileLockContentSingleUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileLockContentSingleUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleUser = "single_user"
    }
}

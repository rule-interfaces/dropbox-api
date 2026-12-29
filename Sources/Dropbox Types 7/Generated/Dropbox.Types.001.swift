public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsFileRequestDeadlineRequest: Hashable, Sendable, JSON.Coded {
        public var deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var allowLateUploads: Dropbox.FileRequestsGracePeriodRequest?

        public init(deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, allowLateUploads: Dropbox.FileRequestsGracePeriodRequest? = nil) {
            self.deadline = deadline
            self.allowLateUploads = allowLateUploads
        }
    }
}

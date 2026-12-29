public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLabelTypeUserDefinedTag: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLabelTypeUserDefinedTag.Tag

        public init() {
            self.tag = .userDefinedTag
        }

        private init(tag: Dropbox.TeamLogLabelTypeUserDefinedTag.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLabelTypeUserDefinedTag.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLabelTypeUserDefinedTag {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDefinedTag = "user_defined_tag"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFileRequestDeadline: Hashable, Sendable, JSON.Coded {
        public var allowLateUploads: String?
        public var deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(allowLateUploads: String? = nil, deadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.allowLateUploads = allowLateUploads
            self.deadline = deadline
        }
    }
}

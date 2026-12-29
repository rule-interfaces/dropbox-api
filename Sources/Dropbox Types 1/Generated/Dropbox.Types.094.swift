import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberActionLeaveACopy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberActionLeaveACopy.Tag

        public init() {
            self.tag = .leaveACopy
        }

        private init(tag: Dropbox.SharingMemberActionLeaveACopy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberActionLeaveACopy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberActionLeaveACopy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leaveACopy = "leave_a_copy"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingFolderJoinPolicyFromAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone.Tag

        public init() {
            self.tag = .fromAnyone
        }

        private init(tag: Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingFolderJoinPolicyFromAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fromAnyone = "from_anyone"
    }
}

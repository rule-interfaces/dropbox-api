import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSendExternalSharingPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSendExternalSharingPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogSendExternalSharingPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSendExternalSharingPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSendExternalSharingPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

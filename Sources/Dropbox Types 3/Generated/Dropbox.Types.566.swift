import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsChangeDesktopPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeDesktopPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeDesktopPolicy = "device_approvals_change_desktop_policy"
    }
}

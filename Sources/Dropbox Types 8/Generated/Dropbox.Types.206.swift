import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaChangeStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaChangeStatusDetails.Tag
        public var newValue: Dropbox.TeamLogTfaConfiguration
        public var previousValue: Dropbox.TeamLogTfaConfiguration?
        public var usedRescueCode: Bool?

        public init(newValue: Dropbox.TeamLogTfaConfiguration, previousValue: Dropbox.TeamLogTfaConfiguration? = nil, usedRescueCode: Bool? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.usedRescueCode = usedRescueCode
            self.tag = .tfaChangeStatusDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaChangeStatusDetails.Tag, newValue: Dropbox.TeamLogTfaConfiguration, previousValue: Dropbox.TeamLogTfaConfiguration?, usedRescueCode: Bool?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
            self.usedRescueCode = usedRescueCode
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaChangeStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaChangeStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangeStatusDetails = "tfa_change_status_details"
    }
}

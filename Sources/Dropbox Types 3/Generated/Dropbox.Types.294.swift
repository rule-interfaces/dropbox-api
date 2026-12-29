import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy.Tag

        public init() {
            self.tag = .passwordStrengthRequirementsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasswordStrengthRequirementsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordStrengthRequirementsChangePolicy = "password_strength_requirements_change_policy"
    }
}

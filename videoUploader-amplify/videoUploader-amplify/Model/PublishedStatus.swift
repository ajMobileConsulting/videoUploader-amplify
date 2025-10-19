// swiftlint:disable all
import Amplify
import Foundation

public enum PublishedStatus: String, EnumPersistable {
  case publish = "PUBLISH"
  case future = "FUTURE"
  case draft = "DRAFT"
  case pending = "PENDING"
  case `private` = "PRIVATE"
}
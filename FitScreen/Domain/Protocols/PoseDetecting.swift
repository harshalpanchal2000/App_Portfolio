import Foundation
import CoreGraphics

/// Represents key body joint positions from a single frame.
struct BodyPose {
    var leftShoulder: CGPoint?
    var rightShoulder: CGPoint?
    var leftElbow: CGPoint?
    var rightElbow: CGPoint?
    var leftWrist: CGPoint?
    var rightWrist: CGPoint?
    var leftHip: CGPoint?
    var rightHip: CGPoint?
    var leftKnee: CGPoint?
    var rightKnee: CGPoint?
    var leftAnkle: CGPoint?
    var rightAnkle: CGPoint?

    /// Confidence that a full body is detected (0–1).
    var confidence: Float
}

/// Abstracts on-device pose detection (Vision framework).
protocol PoseDetecting {
    /// Process a single video frame and return detected body pose.
    func detectPose(in pixelBuffer: Any) async throws -> BodyPose?
}

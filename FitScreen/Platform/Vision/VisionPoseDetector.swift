import Foundation

// NOTE: In a real Xcode project this would import:
// import Vision
// import CoreML

/// Concrete implementation of PoseDetecting using Apple's Vision framework.
///
/// ## How it works (Phase 2 implementation plan):
///
/// 1. Create a `VNDetectHumanBodyPoseRequest` for each camera frame.
/// 2. Execute the request on a `VNImageRequestHandler` initialized with the CVPixelBuffer.
/// 3. Extract recognized points for: shoulders, elbows, wrists, hips, knees, ankles.
/// 4. Convert VNRecognizedPoint coordinates to our `BodyPose` struct.
/// 5. The pose is passed to the `RepCounting` state machine for exercise detection.
///
/// No external ML model is needed — Vision's built-in body pose detection (iOS 14+)
/// provides all required keypoints. If higher accuracy is needed later, a custom
/// Core ML model can be swapped in via this same protocol.
///
final class VisionPoseDetector: PoseDetecting {
    func detectPose(in pixelBuffer: Any) async throws -> BodyPose? {
        // Phase 2: VNDetectHumanBodyPoseRequest + VNImageRequestHandler
        fatalError("Not implemented — Phase 2")
    }
}

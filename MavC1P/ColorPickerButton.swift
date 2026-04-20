import SwiftUI
import UIKit


class ColorPickerPresenter: NSObject, UIColorPickerViewControllerDelegate {
    var onColorSelected: (Color) -> Void
    var currentColor: UIColor
    
    init(currentColor: UIColor, onColorSelected: @escaping (Color) -> Void) {
        self.currentColor = currentColor
        self.onColorSelected = onColorSelected
    }
    
    func present() {
        let picker = UIColorPickerViewController()
        picker.selectedColor = currentColor
        picker.supportsAlpha = false
        picker.delegate = self
        
        if let sheet = picker.sheetPresentationController {
            sheet.detents = [
                .custom { context in
                    return context.maximumDetentValue * 0.75
                }
            ]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 20
        }
        
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let vc = scene.windows.first?.rootViewController {
            vc.present(picker, animated: true)
        }
    }
    
    func colorPickerViewControllerDidSelectColor(_ viewController: UIColorPickerViewController) {
        onColorSelected(Color(viewController.selectedColor))
    }
    
    func colorPickerViewControllerDidFinish(_ viewController: UIColorPickerViewController) {
        onColorSelected(Color(viewController.selectedColor))
    }
}

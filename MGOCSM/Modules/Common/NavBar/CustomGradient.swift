//
//  CustomGradient.swift
//  MGOCSM
//
//  Created by Ai on 26/07/25.
//

import Foundation
import UIKit

@IBDesignable
class GradientView: UIView {
    
    @IBInspectable var firstColor: UIColor = .clear {
        didSet {
            updateLayer()
        }
    }
    
    @IBInspectable var secondColor: UIColor = .clear {
        didSet {
            updateLayer()
        }
    }
    
    @IBInspectable var isHorizontal: Bool = false {
        didSet {
            updateLayer()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        print("init(frame:) called")
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        print("init(coder:) called")
        setup()
    }
    
    private func setup() {
        print("setup() called")
        updateLayer()
    }
    
    override class var layerClass: AnyClass {
        return CAGradientLayer.self
    }
    
    func updateLayer() {
        guard let layer = self.layer as? CAGradientLayer else { return }
        
        layer.locations = [0, 0.5, 1]
        layer.colors = [secondColor.cgColor, secondColor.cgColor, firstColor.cgColor]
        
        if isHorizontal {
            layer.startPoint = CGPoint(x: 0, y: 0)
            layer.endPoint = CGPoint(x: 1, y: 1)
        } else {
            layer.startPoint = CGPoint(x: 0, y: 0)
            layer.endPoint = CGPoint(x: 1, y: 1)
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateLayer()
    }
}

//
//  UIView+Ext.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//
import UIKit

extension UIView{
    func addSubviews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
}

//
//  ViewController.swift
//  test25090704
//
//  Created by 黃庭璋 on 2025/9/7.
//

import UIKit

class ViewController: UIViewController {
    
    // MARK: - UI 元件
    var scrollView: UIScrollView!
    var contentView: UIView!
    var outputTextView: UITextView!
    var clearButton: UIButton!
    var mainStackView: UIStackView!
    var isUISetup = false // 防止重複設定 UI
    
    // MARK: - JSON 教學管理器
    private lazy var tutorialManager = JSONTutorialManager { [weak self] output in
        self?.appendOutput(output)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        print("🎯 JSON 教學 App 已啟動！")
        print("📚 準備開始學習 JSON 組成與解析...")
    }
    
    // MARK: - 按鈕動作處理
    @objc func tutorialButtonTapped(_ sender: UIButton) {
        let buttonIndex = sender.tag
        print("🔘 按鈕點擊：索引 \(buttonIndex)")
        
        // 自動滾動到頂部以便查看輸出
        DispatchQueue.main.async { [weak self] in
            self?.outputTextView.setContentOffset(.zero, animated: true)
        }
        
        // 調用對應的教學方法
        switch buttonIndex {
        case 0:
            tutorialManager.demonstrateBasicJSONComposition()
        case 1:
            tutorialManager.demonstrateBasicJSONParsing()
        case 2:
            tutorialManager.demonstrateComplexNestedStructure()
        case 3:
            tutorialManager.demonstrateErrorHandling()
        case 4:
            tutorialManager.demonstrateDeepNesting()
        case 5:
            tutorialManager.demonstrateTypeConversion()
        default:
            print("❌ 未知的按鈕索引：\(buttonIndex)")
        }
    }
    
    @objc func clearOutput() {
        print("🧹 清除輸出")
        outputTextView.text = "🎯 JSON 教學輸出區域\n準備開始學習...\n\n點擊上方按鈕開始各種教學範例！"
        
        // 滾動到頂部
        DispatchQueue.main.async { [weak self] in
            self?.outputTextView.setContentOffset(.zero, animated: true)
        }
    }
    
    // MARK: - 輔助方法
    private func appendOutput(_ text: String) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            // 如果是第一次輸出，清除預設文字
            if self.outputTextView.text.contains("準備開始學習...") {
                self.outputTextView.text = ""
            }
            
            self.outputTextView.text += text + "\n"
            
            // 自動滾動到底部
            let bottom = NSMakeRange(self.outputTextView.text.count - 1, 1)
            self.outputTextView.scrollRangeToVisible(bottom)
        }
    }
}

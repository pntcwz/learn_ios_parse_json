//
//  ViewController+UI.swift
//  test25090704
//
//  Created by 黃庭璋 on 2025/9/7.
//

import UIKit

// MARK: - UI 設定擴展
extension ViewController {
    
    func setupUI() {
        // 防止重複設定
        guard !isUISetup else { return }
        isUISetup = true
        
        title = "JSON 教學"
        view.backgroundColor = .systemBackground
        
        // 移除所有現有的子視圖
        view.subviews.forEach { $0.removeFromSuperview() }
        
        // 建立完整的程式化 UI
        setupProgrammaticUI()
    }
    
    private func setupProgrammaticUI() {
        // 建立 ScrollView
        scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.alwaysBounceVertical = true
        scrollView.delaysContentTouches = false  // 改善按鈕響應
        scrollView.canCancelContentTouches = true
        scrollView.bounces = true
        view.addSubview(scrollView)
        
        // 建立內容視圖
        contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        // 先建立按鈕區域（包括清除按鈕）
        addButtons()
        
        // 建立文字顯示區域
        outputTextView = UITextView()
        outputTextView.translatesAutoresizingMaskIntoConstraints = false
        outputTextView.isEditable = false
        outputTextView.isScrollEnabled = true  // 確保 TextView 本身也可以滾動
        outputTextView.showsVerticalScrollIndicator = true
        outputTextView.font = UIFont.monospacedSystemFont(ofSize: 12, weight: .regular)
        outputTextView.backgroundColor = .systemGray6
        outputTextView.layer.cornerRadius = 8
        outputTextView.text = "🎯 JSON 教學輸出區域\n準備開始學習...\n\n點擊上方按鈕開始各種教學範例！"
        outputTextView.layer.borderWidth = 1
        outputTextView.layer.borderColor = UIColor.systemGray4.cgColor
        outputTextView.textContainerInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        contentView.addSubview(outputTextView)
        
        // 設定約束（現在所有元件都已建立）
        setupConstraints()
    }
    
    private func setupConstraints() {
        // 確保所有 UI 元件都已經建立
        guard let clearButton = clearButton,
              let outputTextView = outputTextView else {
            print("❌ 錯誤：UI 元件尚未完全建立")
            return
        }
        
        NSLayoutConstraint.activate([
            // ScrollView 約束 - 確保能滾動到螢幕底部
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            // ContentView 約束 - 設定正確的滾動區域
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            // TextView 約束 - 使用固定較大高度確保能滾動查看完整內容
            outputTextView.topAnchor.constraint(equalTo: clearButton.bottomAnchor, constant: 16),
            outputTextView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            outputTextView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            outputTextView.heightAnchor.constraint(equalToConstant: 500),  // 增加高度確保內容完整顯示
            
            // 使用 TextView 的 bottom 來設定 contentView 的 bottom，確保 ScrollView 可以滾動
            contentView.bottomAnchor.constraint(equalTo: outputTextView.bottomAnchor, constant: 50)
        ])
        
        print("✅ ScrollView 約束已正確設定，支援滾動顯示")
    }
    
    private func addButtons() {
        let buttonTitles = [
            "1. 基礎 JSON 組成",
            "2. 基礎 JSON 解析", 
            "3. 複雜巢狀結構",
            "4. 常見錯誤處理",
            "5. 深層巢狀範例",
            "6. 型別轉換問題"
        ]
        
        // 建立主要按鈕的 StackView（設為類別屬性）
        mainStackView = UIStackView()
        mainStackView.axis = .vertical
        mainStackView.spacing = 12
        mainStackView.distribution = .fillEqually
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        // 建立主要功能按鈕
        for (index, title) in buttonTitles.enumerated() {
            let button = createStyledButton(title: title, tag: index)
            mainStackView.addArrangedSubview(button)
        }
        
        // 建立清除按鈕
        clearButton = UIButton(type: .system)
        clearButton.setTitle("🗑️ 清除輸出", for: .normal)
        clearButton.backgroundColor = .systemRed
        clearButton.setTitleColor(.white, for: .normal)
        clearButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        clearButton.layer.cornerRadius = 8
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        clearButton.addTarget(self, action: #selector(clearOutput), for: .touchUpInside)
        
        // 加入到內容視圖
        contentView.addSubview(mainStackView)
        contentView.addSubview(clearButton)
        
        // 設定按鈕區域的約束
        NSLayoutConstraint.activate([
            // 主要按鈕堆疊
            mainStackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            mainStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            mainStackView.heightAnchor.constraint(equalToConstant: CGFloat(buttonTitles.count * 50 + (buttonTitles.count - 1) * 12)),
            
            // 清除按鈕
            clearButton.topAnchor.constraint(equalTo: mainStackView.bottomAnchor, constant: 16),
            clearButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            clearButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            clearButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        print("✅ 所有按鈕已建立，包括清除按鈕")
    }
    
    func createStyledButton(title: String, tag: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tag = tag
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        
        // 設定按鈕點擊動作
        button.addTarget(self, action: #selector(tutorialButtonTapped(_:)), for: .touchUpInside)
        
        return button
    }
}

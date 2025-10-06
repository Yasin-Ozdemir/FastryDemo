//
//  DataManager.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//
protocol MockDataManagerProtocol {
    func getBlogs() -> [Blog]
}
final class MockDataManager : MockDataManagerProtocol {
    func getBlogs() -> [Blog] {
        return [Blog(imageName: "spagetti", title: "The Science of Timing: Why When You Eat Matters as Much as What You Eat", description: "Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real"), Blog(imageName: "spagetti", title: "The Hidden Hunger of Modern Diets", description: "Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real"),Blog(imageName: "spagetti", title: "Intermittent Fasting : More Than Just a Trend", description: "Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real"),Blog(imageName: "spagetti", title: "The Hidden Hunger of Modern Diets", description: "Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real"),Blog(imageName: "spagetti", title: "Mock Title Mock Title Mock Title Mock Title", description: "Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real-plenty of calories but nutrient-poor foods. Hidden hunger is real")]
    }
}

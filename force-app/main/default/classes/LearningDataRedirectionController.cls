/**
 * Created by golabeks on 2015-12-11.
 */

public with sharing class LearningDataRedirectionController {
    public LearningDataRedirectionController(ApexPages.StandardController stdController) {
        goToLearningApp();
    }
    public static PageReference goToLearningApp() {
        return new PageReference('/test40/LearningApplication.app');
    }
}
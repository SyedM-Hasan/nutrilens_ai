**NutriTrack AI: Technical Specification & Documentation**
==========================================================

**1\. Project Overview**
------------------------

**NutriTrack AI** is a high-precision nutritional analysis application built with Flutter. The app leverages Computer Vision (CV) to identify food items from images, deconstruct complex dishes into constituent ingredients, and provide a verified caloric breakdown.

The primary goal is to achieve **100% nutritional accuracy** by combining automated AI detection with a "Human-in-the-Loop" (HITL) verification system.

**2\. Core Features & Handling**
--------------------------------

**FeatureDescriptionTechnical HandlingPrecision Scanner**3D visual analysis of food portions using dual-angle photography.Uses **Google ML Kit** for object detection and **TFLite** for semantic segmentation.**Recipe Deconstructor**Breaks down combined dishes (e.g., stews, mixed salads) into individual ingredients.Maps identified dishes to a **Probabilistic Recipe Model** to estimate internal components.**Historical Analytics**Visualizes daily and weekly nutritional trends.Implemented using the fl\_chart package for high-performance rendering.

**3\. Technical Architecture**
------------------------------

### **A. Algorithms**

1.  **Semantic Segmentation (Mask R-CNN / YOLOv8):** Unlike standard bounding boxes, segmentation identifies the exact pixels belonging to a food item. This allows the app to calculate the **surface area** ($A$) of the food.
    
2.  **Volumetric Estimation:** Since a 2D image lacks depth, the app uses a **Reference Object Calibration** algorithm. By comparing the food's pixel density to a known object (e.g., a credit card or standard spoon), it estimates volume ($V$).
    
3.  The total energy is calculated using the following formula:$$Total Calories = \\sum\_{i=1}^{n} (V\_i \\times \\rho\_i \\times C\_i)$$Where:
    
    *   $V\_i$ = Estimated Volume of ingredient $i$
        
    *   $\\rho\_i$ = Density constant of ingredient $i$
        
    *   $C\_i$ = Caloric density (kcal/gram)
        

### **B. Data Structures**

*   **Nutritional Entity Model (Dart Class):** A recursive data structure that handles both single items and nested "Combined Dishes."
    
*   **Time-Series Intake Map:** A Map structure optimized for $O(1)$ retrieval of historical records for graphing.
    
*   **Tensors:** Used during the inference phase to handle high-dimensional image data before converting it into readable JSON.
    

**4\. Maintaining 100% Accuracy**
---------------------------------

To move beyond the standard 85% accuracy of AI, NutriTrack AI employs a **Verification Layer**:

1.  **The "Ground Truth" Modal:** After AI analysis, the user is presented with a list of ingredients and quantities. The user must confirm or adjust these values.
    
2.  **Hidden Variable Inference:** The algorithm prompts the user for "invisible" ingredients that significantly impact calories, such as:
    
    *   Cooking fats (Oil, Butter, Ghee).
        
    *   Added sugars or dressings.
        
3.  **Regional Localization:** The app uses GPS data to prioritize local food databases (e.g., identifying "Basmati Rice" specifically in South Asian contexts vs. "Jasmine Rice" in East Asian contexts).
    

**5\. Implementation Blockages & Challenges**
---------------------------------------------

### **I. Occlusion (The "Stacking" Problem)**

*   **Issue:** AI cannot see ingredients hidden at the bottom of a bowl or inside a sandwich.
    
*   **Mitigation:** The "Deconstructor" feature assumes standard recipes for identified dishes and asks the user to confirm the "hidden" layers.
    

### **II. Density Variance**

*   **Issue:** 100ml of whipped cream has a vastly different caloric value than 100ml of liquid cream, yet they look identical to a camera.
    
*   **Mitigation:** Implementation of a "Texture Analysis" sub-model to detect aeration and state.
    

### **III. Real-Time Processing Latency**

*   **Issue:** Running heavy segmentation models on mobile devices can cause lag.
    
*   **Mitigation:** Use **Isolates** in Flutter to run AI inference on a separate background thread, keeping the UI responsive.
    

**6\. Development Roadmap**
---------------------------

1.  **Sprint 1:** Integration of Flutter Camera and Google ML Kit for basic object labeling.
    
2.  **Sprint 2:** Implementation of the **Recipe Deconstructor** UI and API integration (Nutritionix/Edamam).
    
3.  **Sprint 3:** Building the fl\_chart dashboard and local SQLite storage logic.
    
4.  **Sprint 4:** Refining the Volumetric Estimation algorithm for "100% Accuracy" verification.
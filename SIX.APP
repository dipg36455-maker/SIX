        <div class="disclaimer">
            <h3>⚠️ Important Disclaimer</h3>
            <p>This is a DEMONSTRATION tool only. It does NOT provide medical diagnosis or treatment. Results are simulated for educational purposes. Always consult a dermatologist for professional skin advice.</p>
        </div>
    </header>
    
    <main>
        <section class="upload-section" id="upload-area">
            <div class="upload-icon">📷</div>
            <h2>Upload Your Photo</h2>
            <p>For best results, use a clear, well-lit frontal face photo</p>
            
            <label for="file-input" class="upload-btn">Choose Image</label>
            <input type="file" id="file-input" accept="image/*">
            <p>or drag and drop here</p>
            
            <div class="image-preview" id="image-preview">
                <img class="preview-image" id="preview-image" src="" alt="Preview">
            </div>
            
            <button class="analyze-btn" id="analyze-btn">Analyze Skin</button>
        </section>
        
        <div class="loading" id="loading">
            <div class="spinner"></div>
            <p>Analyzing your skin type...</p>
        </div>
        
        <section class="results-section" id="results-section">
            <h2>Your Skin Analysis Results</h2>
            
            <div class="results-container">
                <div class="result-card">
                    <h3><span class="icon">🔍</span> Detected Skin Type</h3>
                    <div class="skin-type" id="skin-type">Normal</div>
                    <p>Based on our analysis of skin texture, tone, and visible characteristics.</p>
                </div>
                
                <div class="result-card">
                    <h3><span class="icon">💡</span> Skincare Suggestions</h3>
                    <ul class="suggestions-list" id="suggestions-list">
                        <li><span class="icon">🧴</span> Use gentle, pH-balanced cleanser</li>
                        <li><span class="icon">☀️</span> Apply broad-spectrum SPF 30+ daily</li>
                        <li><span class="icon">💧</span> Hydrate with non-comedogenic moisturizer</li>
                        <li><span class="icon">🌙</span> Consider retinoid serum for evening routine</li>
                    </ul>
                </div>
            </div>
            
            <div class="disclaimer" style="margin-top: 25px;">
                <h3>📋 Remember</h3>
                <p>These suggestions are generic recommendations. Individual skin needs vary. Patch test new products and consult a skincare professional for personalized advice.</p>
            </div>
        </section>
    </main>
    
    <footer>
        <p>AI Skin Scan Demo • For Educational Purposes Only • Not a Medical Device</p>
        <p style="margin-top: 5px; font-size: 0.8rem;">Results are simulated based on sample data patterns</p>
    </footer>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const fileInput = document.getElementById('file-input');
        const uploadArea = document.getElementById('upload-area');
        const previewContainer = document.getElementById('image-preview');
        const previewImage = document.getElementById('preview-image');
        const analyzeBtn = document.getElementById('analyze-btn');
        const loading = document.getElementById('loading');
        const resultsSection = document.getElementById('results-section');
        const skinTypeElement = document.getElementById('skin-type');
        const suggestionsList = document.getElementById('suggestions-list');
        
        // Skin type data for simulation
        const skinTypes = [
            { type: "Normal", desc: "Balanced skin with few concerns" },
            { type: "Oily", desc: "Excess sebum production, shiny appearance" },
            { type: "Dry", desc: "Lacking moisture, may feel tight" },
            { type: "Combination", desc: "Oily T-zone with dry cheeks" },
            { type: "Sensitive", desc: "Reactive to products, prone to redness" }
        ];
        
        // Skincare suggestions based on skin type
        const suggestions = {
            "Normal": [
                "Maintain with gentle, balanced skincare",
                "Use lightweight moisturizer with antioxidants",
                "Apply SPF 30+ daily for protection",
                "Exfoliate 1-2 times weekly"
            ],
            "Oily": [
                "Use oil-free, non-comedogenic products",
                "Try salicylic acid or niacinamide",
                "Apply mattifying sunscreen",
                "Clay masks 1-2 times weekly"
            ],
            "Dry": [
                "Rich, creamy moisturizers with ceramides",
                "Avoid harsh, drying cleansers",
                "Hydrating serums with hyaluronic acid",
                "Overnight hydrating masks"
            ],
            "Combination": [
                "Use different products for different zones",
                "Lightweight moisturizer overall",
                "Targeted treatment for oily areas",
                "Gentle exfoliation 2-3 times weekly"
            ],
            "Sensitive": [
                "Fragrance-free, minimal ingredient products",
                "Patch test all new products",
                "Soothing ingredients like aloe or oat",
                "Physical sunscreen instead of chemical"
            ]
        };
        
        // Handle drag and drop
        uploadArea.addEventListener('dragover', function(e) {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        });
        
        uploadArea.addEventListener('dragleave', function() {
            uploadArea.classList.remove('drag-over');
        });
        
        uploadArea.addEventListener('drop', function(e) {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            
            if (e.dataTransfer.files.length) {
                handleImageUpload(e.dataTransfer.files[0]);
            }
        });
        
        // Handle file input change
        fileInput.addEventListener('change', function() {
            if (this.files && this.files[0]) {
                handleImageUpload(this.files[0]);
            }
        });
        
        // Handle image upload and preview
        function handleImageUpload(file) {
            if (!file.type.match('image.*')) {
                alert('Please select an image file');
                return;
            }
            
            const reader = new FileReader();
            
            reader.onload = function(e) {
                previewImage.src = e.target.result;
                previewContainer.style.display = 'block';
                analyzeBtn.style.display = 'inline-block';
                
                // Scroll to analyze button
                analyzeBtn.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
            };
            
            reader.readAsDataURL(file);
        }
        
        // Handle analyze button click
        analyzeBtn.addEventListener('click', function() {
            if (!previewImage.src) {
                alert('Please upload an image first');
                return;
            }
            
            // Show loading
            loading.style.display = 'block';
            analyzeBtn.style.display = 'none';
            
            // Simulate AI processing delay
            setTimeout(() => {
                // Hide loading
                loading.style.display = 'none';
                
                // Generate random skin type for demo
                const randomIndex = Math.floor(Math.random() * skinTypes.length);
                const selectedSkinType = skinTypes[randomIndex];
                
                // Update skin type display
                skinTypeElement.textContent = selectedSkinType.type;
                
                // Update suggestions
                suggestionsList.innerHTML = '';
                suggestions[selectedSkinType.type].forEach((suggestion, index) => {
                    const li = document.createElement('li');
                    const icons = ['🧴', '☀️', '💧', '🌙', '✨', '🛡️'];
                    li.innerHTML = `<span class="icon">${icons[index] || '💡'}</span> ${suggestion}`;
                    suggestionsList.appendChild(li);
                });
                
                // Show results section
                resultsSection.style.display = 'block';
                
                // Scroll to results
                resultsSection.scrollIntoView({ behavior: 'smooth' });
            }, 2000);
        });
        
        // Initialize with a sample skin type for demo purposes
        skinTypeElement.textContent = "Normal";
    });
</script>

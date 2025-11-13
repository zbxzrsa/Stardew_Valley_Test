<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="动物利润计算器" pageSubtitle="计算动物养殖的详细利润" currentPage="animal-calculator" 
                   pageDescription="专业的星露谷物语动物利润计算器，支持多种动物、住房类型、心情状态计算" 
                   breadcrumbs="[{label: '计算器', url: '${pageContext.request.contextPath}/calculator'}, {label: '动物利润计算器'}]"
                   customJs="calculator/animal-calculator.js">

<div class="calculator-container">
    <div class="calculator-header">
        <h1>动物利润计算器</h1>
        <p class="calculator-description">精确计算各种动物的养殖利润，帮助您做出最优的养殖决策</p>
    </div>
    
    <div class="calculator-content">
        <div class="calculator-inputs">
            <div class="input-section">
                <h3>动物选择</h3>
                <div class="form-group">
                    <label for="animalSelect">选择动物</label>
                    <select id="animalSelect" class="form-control">
                        <option value="">请选择动物...</option>
                        <optgroup label="鸡舍动物">
                            <c:forEach items="${coopAnimals}" var="animal">
                                <option value="${animal.id}" 
                                        data-name="${animal.name}"
                                        data-type="${animal.type}"
                                        data-buy-price="${animal.buyPrice}"
                                        data-sell-price="${animal.sellPrice}"
                                        data-product="${animal.product}"
                                        data-product-price="${animal.productPrice}"
                                        data-product-frequency="${animal.productFrequency}"
                                        data-happiness-affect="${animal.happinessAffect}">
                                    ${animal.name} - 购买价: ${animal.buyPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="畜棚动物">
                            <c:forEach items="${barnAnimals}" var="animal">
                                <option value="${animal.id}"
                                        data-name="${animal.name}"
                                        data-type="${animal.type}"
                                        data-buy-price="${animal.buyPrice}"
                                        data-sell-price="${animal.sellPrice}"
                                        data-product="${animal.product}"
                                        data-product-price="${animal.productPrice}"
                                        data-product-frequency="${animal.productFrequency}"
                                        data-happiness-affect="${animal.happinessAffect}">
                                    ${animal.name} - 购买价: ${animal.buyPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="特殊动物">
                            <c:forEach items="${specialAnimals}" var="animal">
                                <option value="${animal.id}"
                                        data-name="${animal.name}"
                                        data-type="${animal.type}"
                                        data-buy-price="${animal.buyPrice}"
                                        data-sell-price="${animal.sellPrice}"
                                        data-product="${animal.product}"
                                        data-product-price="${animal.productPrice}"
                                        data-product-frequency="${animal.productFrequency}"
                                        data-happiness-affect="${animal.happinessAffect}">
                                    ${animal.name} - 购买价: ${animal.buyPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                    </select>
                </div>
                
                <div id="animalInfo" class="animal-info" style="display: none;">
                    <div class="animal-details">
                        <img id="animalImage" src="" alt="" class="animal-image">
                        <div class="animal-stats">
                            <h4 id="animalName"></h4>
                            <div class="stat-item">
                                <span class="stat-label">购买价格:</span>
                                <span id="animalBuyPrice" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">出售价格:</span>
                                <span id="animalSellPrice" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">产品:</span>
                                <span id="animalProduct" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">产品价格:</span>
                                <span id="animalProductPrice" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">产出频率:</span>
                                <span id="animalProductFrequency" class="stat-value"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="input-section">
                <h3>养殖参数</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="animalQuantity">动物数量</label>
                        <input type="number" id="animalQuantity" class="form-control" value="1" min="1" max="100">
                        <small class="form-text">单位：只</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="housingType">住房类型</label>
                        <select id="housingType" class="form-control">
                            <option value="basic">基础住房</option>
                            <option value="big">大住房</option>
                            <option value="deluxe">豪华住房</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="happinessLevel">心情等级</label>
                        <select id="happinessLevel" class="form-control">
                            <option value="0">非常不开心</option>
                            <option value="25">不开心</option>
                            <option value="50">一般</option>
                            <option value="75">开心</option>
                            <option value="100">非常开心</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="friendshipLevel">友谊等级</label>
                        <input type="number" id="friendshipLevel" class="form-control" value="0" min="0" max="5">
                        <small class="form-text">影响产品质量</small>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="farmingDays">养殖天数</label>
                    <input type="number" id="farmingDays" class="form-control" value="28" min="1" max="365">
                    <small class="form-text">建议至少计算一个季节（28天）</small>
                </div>
            </div>
            
            <div class="input-section">
                <h3>设备配置</h3>
                <div class="equipment-grid">
                    <div class="equipment-item">
                        <input type="checkbox" id="autoFeeder" class="form-check-input">
                        <label for="autoFeeder" class="form-check-label">
                            自动喂食器
                            <small class="equipment-desc">自动喂食，提高心情</small>
                        </label>
                    </div>
                    
                    <div class="equipment-item">
                        <input type="checkbox" id="heater" class="form-check-input">
                        <label for="heater" class="form-check-label">
                            加热器
                            <small class="equipment-desc">冬季保持温暖</small>
                        </label>
                    </div>
                    
                    <div class="equipment-item">
                        <input type="checkbox" id="milker" class="form-check-input">
                        <label for="milker" class="form-check-label">
                            挤奶桶
                            <small class="equipment-desc">挤奶用（奶牛、山羊）</small>
                        </label>
                    </div>
                    
                    <div class="equipment-item">
                        <input type="checkbox" id="shears" class="form-check-input">
                        <label for="shears" class="form-check-label">
                            剪刀
                            <small class="equipment-desc">剪毛用（绵羊、兔子）</small>
                        </label>
                    </div>
                </div>
            </div>
            
            <div class="input-section">
                <h3>职业加成</h3>
                <div class="form-group">
                    <label for="rancherProfession">牧场主职业</label>
                    <select id="rancherProfession" class="form-control">
                        <option value="none">无</option>
                        <option value="rancher">牧场主（动物产品售价+20%）</option>
                        <option value="coopmaster">鸡舍大师（鸡舍动物友谊+50%）</option>
                        <option value="shepherd">牧羊人（畜棚动物友谊+50%）</option>
                    </select>
                </div>
            </div>
            
            <button type="button" id="calculateBtn" class="btn btn-primary btn-block">
                <i class="icon-calculator"></i>
                计算利润
            </button>
            
            <c:if test="${not empty sessionScope.user}">
                <button type="button" id="saveResultBtn" class="btn btn-secondary btn-block" style="display: none;">
                    <i class="icon-save"></i>
                    保存计算结果
                </button>
            </c:if>
        </div>
        
        <div class="calculator-results" id="resultsSection" style="display: none;">
            <div class="results-header">
                <h3>计算结果</h3>
                <button type="button" class="btn btn-outline" onclick="window.print()">
                    <i class="icon-print"></i>
                    打印结果
                </button>
            </div>
            
            <div class="results-summary">
                <div class="summary-card">
                    <div class="summary-item">
                        <span class="summary-label">总利润</span>
                        <span class="summary-value profit" id="totalProfit">0</span>
                        <span class="summary-unit">g</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">日均利润</span>
                        <span class="summary-value" id="dailyProfit">0</span>
                        <span class="summary-unit">g/天</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">投资回报率</span>
                        <span class="summary-value" id="roi">0</span>
                        <span class="summary-unit">%</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">回本天数</span>
                        <span class="summary-value" id="paybackDays">0</span>
                        <span class="summary-unit">天</span>
                    </div>
                </div>
                <div class="chart-container">
                    <canvas id="animalProfitChart" width="480" height="220"></canvas>
                </div>
            </div>
            
            <div class="results-details">
                <div class="detail-section">
                    <h4>成本明细</h4>
                    <div class="detail-table">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>项目</th>
                                    <th>数量</th>
                                    <th>单价</th>
                                    <th>总价</th>
                                </tr>
                            </thead>
                            <tbody id="costDetails">
                                <!-- 动态生成 -->
                            </tbody>
                        </table>
                    </div>
                </div>
                
                <div class="detail-section">
                    <h4>收入明细</h4>
                    <div class="detail-table">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>项目</th>
                                    <th>数量</th>
                                    <th>单价</th>
                                    <th>总价</th>
                                </tr>
                            </thead>
                            <tbody id="revenueDetails">
                                <!-- 动态生成 -->
                            </tbody>
                        </table>
                    </div>
                </div>
                
                <div class="detail-section">
                    <h4>养殖详情</h4>
                    <div class="farming-info" id="farmingInfo">
                        <!-- 动态生成 -->
                    </div>
                </div>
                
                <div class="detail-section">
                    <h4>心情影响分析</h4>
                    <div class="happiness-analysis" id="happinessAnalysis">
                        <!-- 动态生成 -->
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="calculator-tips">
        <h3>使用提示</h3>
        <ul class="tips-list">
            <li><i class="icon-lightbulb"></i> 保持动物心情愉快可以提高产品质量和产量</li>
            <li><i class="icon-lightbulb"></i> 每天抚摸动物、确保有食物和水可以提高心情</li>
            <li><i class="icon-lightbulb"></i> 冬季使用加热器可以防止动物心情下降</li>
            <li><i class="icon-lightbulb"></i> 自动喂食器可以确保动物不会挨饿</li>
            <li><i class="icon-lightbulb"></i> 牧场主职业可以显著提高动物产品售价</li>
        </ul>
    </div>
</div>

</layout:mainLayout>

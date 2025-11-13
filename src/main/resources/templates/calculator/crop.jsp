<%@ taglib uri="http://jakarta.ee/taglibs/core" prefix="c" %>
<%@ taglib uri="http://jakarta.ee/taglibs/fmt" prefix="fmt" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="layout" %>

<layout:mainLayout pageTitle="作物利润计算器" pageSubtitle="计算作物种植的详细利润" currentPage="crop-calculator" 
                   pageDescription="专业的星露谷物语作物利润计算器，支持多种作物、季节、技能等级计算" 
                   breadcrumbs="[{label: '计算器', url: '${pageContext.request.contextPath}/calculator'}, {label: '作物利润计算器'}]"
                   customJs="calculator/crop-calculator.js">

<div class="calculator-container">
    <div class="calculator-header">
        <h1>作物利润计算器</h1>
        <p class="calculator-description">精确计算各种作物的种植利润，帮助您做出最优的种植决策</p>
    </div>
    
    <div class="calculator-content">
        <div class="calculator-inputs">
            <div class="input-section">
                <h3>作物选择</h3>
                <div class="form-group">
                    <label for="cropSelect">选择作物</label>
                    <select id="cropSelect" class="form-control">
                        <option value="">请选择作物...</option>
                        <optgroup label="春季作物">
                            <c:forEach items="${springCrops}" var="crop">
                                <option value="${crop.id}" 
                                        data-name="${crop.name}"
                                        data-price="${crop.sellPrice}"
                                        data-seed-price="${crop.seedPrice}"
                                        data-growth-time="${crop.growthTime}"
                                        data-seasons="${crop.seasons}"
                                        data-regrowth="${crop.regrowthTime}"
                                        data-yield="${crop.yield}"
                                        data-experience="${crop.experience}">
                                    ${crop.name} - 售价: ${crop.sellPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="夏季作物">
                            <c:forEach items="${summerCrops}" var="crop">
                                <option value="${crop.id}"
                                        data-name="${crop.name}"
                                        data-price="${crop.sellPrice}"
                                        data-seed-price="${crop.seedPrice}"
                                        data-growth-time="${crop.growthTime}"
                                        data-seasons="${crop.seasons}"
                                        data-regrowth="${crop.regrowthTime}"
                                        data-yield="${crop.yield}"
                                        data-experience="${crop.experience}">
                                    ${crop.name} - 售价: ${crop.sellPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="秋季作物">
                            <c:forEach items="${autumnCrops}" var="crop">
                                <option value="${crop.id}"
                                        data-name="${crop.name}"
                                        data-price="${crop.sellPrice}"
                                        data-seed-price="${crop.seedPrice}"
                                        data-growth-time="${crop.growthTime}"
                                        data-seasons="${crop.seasons}"
                                        data-regrowth="${crop.regrowthTime}"
                                        data-yield="${crop.yield}"
                                        data-experience="${crop.experience}">
                                    ${crop.name} - 售价: ${crop.sellPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="冬季作物">
                            <c:forEach items="${winterCrops}" var="crop">
                                <option value="${crop.id}"
                                        data-name="${crop.name}"
                                        data-price="${crop.sellPrice}"
                                        data-seed-price="${crop.seedPrice}"
                                        data-growth-time="${crop.growthTime}"
                                        data-seasons="${crop.seasons}"
                                        data-regrowth="${crop.regrowthTime}"
                                        data-yield="${crop.yield}"
                                        data-experience="${crop.experience}">
                                    ${crop.name} - 售价: ${crop.sellPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                        <optgroup label="特殊作物">
                            <c:forEach items="${specialCrops}" var="crop">
                                <option value="${crop.id}"
                                        data-name="${crop.name}"
                                        data-price="${crop.sellPrice}"
                                        data-seed-price="${crop.seedPrice}"
                                        data-growth-time="${crop.growthTime}"
                                        data-seasons="${crop.seasons}"
                                        data-regrowth="${crop.regrowthTime}"
                                        data-yield="${crop.yield}"
                                        data-experience="${crop.experience}">
                                    ${crop.name} - 售价: ${crop.sellPrice}g
                                </option>
                            </c:forEach>
                        </optgroup>
                    </select>
                </div>
                
                <div id="cropInfo" class="crop-info" style="display: none;">
                    <div class="crop-details">
                        <img id="cropImage" src="" alt="" class="crop-image">
                        <div class="crop-stats">
                            <h4 id="cropName"></h4>
                            <div class="stat-item">
                                <span class="stat-label">售价:</span>
                                <span id="cropPrice" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">种子价格:</span>
                                <span id="cropSeedPrice" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">生长时间:</span>
                                <span id="cropGrowthTime" class="stat-value"></span>
                            </div>
                            <div class="stat-item">
                                <span class="stat-label">收获季节:</span>
                                <span id="cropSeasons" class="stat-value"></span>
                            </div>
                            <div class="stat-item" id="regrowthInfo" style="display: none;">
                                <span class="stat-label">再生长时间:</span>
                                <span id="cropRegrowth" class="stat-value"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="input-section">
                <h3>种植参数</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="quantity">种植数量</label>
                        <input type="number" id="quantity" class="form-control" value="1" min="1" max="10000">
                        <small class="form-text">单位：株</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="fertilizer">肥料类型</label>
                        <select id="fertilizer" class="form-control">
                            <option value="none">无肥料</option>
                            <option value="basic">基础肥料</option>
                            <option value="quality">优质肥料</option>
                            <option value="deluxe">高级肥料</option>
                            <option value="speed">生长激素</option>
                            <option value="deluxe-speed">高级生长激素</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="farmingLevel">耕种等级</label>
                        <input type="number" id="farmingLevel" class="form-control" value="0" min="0" max="10">
                        <small class="form-text">影响作物品质</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="profession">职业</label>
                        <select id="profession" class="form-control">
                            <option value="none">无</option>
                            <option value="tiller">农场主（作物售价+10%）</option>
                            <option value="agriculturist">农业学家（生长速度+10%）</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="season">当前季节</label>
                    <select id="season" class="form-control">
                        <option value="spring">春季</option>
                        <option value="summer">夏季</option>
                        <option value="autumn">秋季</option>
                        <option value="winter">冬季</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="days">种植天数</label>
                    <input type="number" id="days" class="form-control" value="28" min="1" max="112">
                    <small class="form-text">一个季节28天，多个季节请相应增加</small>
                </div>
            </div>
            
            <div class="input-section">
                <h3>高级选项</h3>
                <div class="form-check">
                    <input type="checkbox" id="greenhouse" class="form-check-input">
                    <label for="greenhouse" class="form-check-label">温室种植（无视季节限制）</label>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" id="artisan" class="form-check-input">
                    <label for="artisan" class="form-check-label">工匠职业（加工品售价+40%）</label>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" id="preserve" class="form-check-input">
                    <label for="preserve" class="form-check-label">制作腌菜/果酱（需要工匠职业）</label>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" id="keg" class="form-check-input">
                    <label for="keg" class="form-check-label">酿酒（需要工匠职业）</label>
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
                </div>
                <div class="chart-container">
                    <canvas id="cropProfitChart" width="480" height="220"></canvas>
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
                    <h4>种植详情</h4>
                    <div class="planting-info" id="plantingInfo">
                        <!-- 动态生成 -->
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="calculator-tips">
        <h3>使用提示</h3>
        <ul class="tips-list">
            <li><i class="icon-lightbulb"></i> 选择适合当前季节的作物可以获得更好的收益</li>
            <li><i class="icon-lightbulb"></i> 使用肥料可以提高作物品质，增加收入</li>
            <li><i class="icon-lightbulb"></i> 温室种植可以无视季节限制，全年种植任何作物</li>
            <li><i class="icon-lightbulb"></i> 工匠职业配合加工设备可以获得更高利润</li>
            <li><i class="icon-lightbulb"></i> 考虑作物的再生长特性，可以节省种子成本</li>
        </ul>
    </div>
</div>

</layout:mainLayout>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>

<tags:mainLayout pageTitle="绑定游戏存档" pageSubtitle="关联本地或云端游戏存档" currentPage="account">
    <section class="content-section">
        <div class="section-header">
            <h2 class="section-title">绑定游戏存档</h2>
            <p class="section-description">选择方式将您的星露谷物语存档与账户关联</p>
        </div>

        <div class="steps">
            <div class="step">
                <span class="step-index">1</span>
                <span class="step-label">选择绑定方式</span>
            </div>
            <div class="step">
                <span class="step-index">2</span>
                <span class="step-label">上传或授权</span>
            </div>
            <div class="step">
                <span class="step-index">3</span>
                <span class="step-label">校验并完成</span>
            </div>
        </div>

        <div class="bind-options">
            <div class="bind-card">
                <h3>本地存档绑定</h3>
                <p>从本地文件系统选择存档文件进行绑定。</p>
                <form action="${pageContext.request.contextPath}/account/bind-save/local" method="post" enctype="multipart/form-data">
                    <input type="file" name="saveFile" accept=".sav,.json,.zip" required />
                    <button type="submit" class="btn btn-primary">上传并绑定</button>
                </form>
                <div class="note">支持的文件类型：.sav、.json、.zip；文件大小不超过 20MB。</div>
            </div>

            <div class="bind-card">
                <h3>云端存档绑定</h3>
                <p>通过云端平台（如Steam云）进行账户授权后绑定。</p>
                <a href="#" class="btn btn-outline" onclick="alert('云端绑定功能待实现')">授权并绑定</a>
                <div class="note">授权后将读取云端存档列表进行选择（功能开发中）。</div>
            </div>
        </div>

        <div class="helper-section">
            <h3>如何找到本地存档</h3>
            <ul>
                <li>Windows: C:\\Users\\&lt;你的用户名&gt;\\AppData\\Roaming\\StardewValley\\Saves</li>
                <li>macOS: ~/Library/Application Support/StardewValley/Saves</li>
                <li>Linux: ~/.config/StardewValley/Saves</li>
            </ul>
            <div class="tips">
                <h4>提示</h4>
                <ul>
                    <li>请确保在游戏关闭状态下绑定，以避免文件占用。</li>
                    <li>我们仅用于解析必要的存档数据，不会上传隐私信息。</li>
                    <li>绑定成功后可在“个人中心 → 存档管理”查看与解绑。</li>
                </ul>
            </div>
        </div>

        <c:if test="${not empty message}">
            <div class="result-section">
                <div class="alert success">
                    <span class="alert-title">绑定成功</span>
                    <p>${message}</p>
                </div>
            </div>
        </c:if>
    </section>
</tags:mainLayout>

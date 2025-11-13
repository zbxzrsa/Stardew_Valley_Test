<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="tags" %>

<tags:mainLayout pageTitle="游戏论坛" pageSubtitle="讨论、分享与交流" currentPage="community">
    <section class="content-section">
        <div class="section-header">
            <h2 class="section-title">社区论坛</h2>
            <p class="section-description">欢迎参与星露谷物语相关话题讨论</p>
        </div>

        <div class="forum-actions">
            <a class="btn btn-primary" href="https://forums.stardewvalley.net/" target="_blank" rel="noopener">前往官方论坛</a>
            <a class="btn btn-outline" href="https://www.reddit.com/r/StardewValley/" target="_blank" rel="noopener">Reddit社区</a>
        </div>

        <div class="forum-guide">
            <h3>发帖须知</h3>
            <ul>
                <li>请文明用语，尊重其他玩家。</li>
                <li>标题清晰，内容尽量完整，附上截图更佳。</li>
                <li>求助帖请标注【求助】，经验分享请标注【攻略】。</li>
            </ul>
        </div>

        <div class="forum-sections">
            <div class="section-card">
                <h4>新手提问</h4>
                <p>基础玩法、开荒路线等问题集中讨论区。</p>
            </div>
            <div class="section-card">
                <h4>进阶攻略</h4>
                <p>高效种植、动物收益、矿洞速刷等经验分享。</p>
            </div>
            <div class="section-card">
                <h4>模组与工具</h4>
                <p>常用Mod推荐、存档工具与辅助脚本讨论。</p>
            </div>
        </div>

        <div class="embed-section">
            <p>站内讨论区开发中，后续将提供发帖、评论与搜索功能。</p>
        </div>
    </section>
</tags:mainLayout>
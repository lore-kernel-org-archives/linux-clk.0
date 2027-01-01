Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841918;
	b=llQwhG9VBxrdnqHd189i8JmSWTQCBTFoZ8l2pdyzJcAQW0AjmnMh1H9JVK/CSyMHcI2J
	 2Texyrun0vwpOG5jVwuveQvTHLeMv991nVE9YHPObEhnu4WkvT+PaEZT3viVh3y6TtdoJ
	 QweoKBBa7XhDanWIcwR5y/K1FBpUWfQdwmG3gg7lri14F+OXp9Pv5P/bMNhXrY2KQ2XN4
	 24K4DAe0mpvSmIyHHN4cf+OMCqe2n4jqBN1Ues7wf7Evr91LARmrUOg3Z3Ge0YZ8iH5tE
	 He1KQez+6nM4FA1qeu+EGi9Foq/FFPcnbCHFLFA/elAkbsuoIQ8abfJrwfGSmAMvHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841918;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=6rjXtg5QeUzhHVmyuvjodvljKKx+cYNVeEz+XxjyF50=;
	b=N/tm9y57SoztaW6EyV9J25BFMmdaF5NhAbFUhYO6RcPz3Gi3gl9RyNYGK6JlaJtHkSkt
	 AVpa/CoGq0fIm4sar0LWp0RfZiDpvfJOSAmzq6K3iNLwSHIPHX+ibd4ZxzXCNJa56JrAB
	 axxheh35qk4L5DNoAdCKe0QTOmWoyaXPwa0cDgsGsKkQXQNA0tQxzpL6UfsjynTNY61Eg
	 H97YIzdqE5QyYLfdbYdCY4JbhGKqdTQRABWdFKwM699B6k8xjSMKRll5VVNBWaBrwgNxs
	 64q9nw6h0J7qPV7/lLYAL6ubVzoMoDYRSbuaYyZ289Bcapm2GeS+K4gyhHvTmt+Yzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=n6O+MCUs;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6F2606A31F;
	Fri,  1 Jan 2027 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=n6O+MCUs
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 7D56F4C442F958;
	Fri, 01 Jan 2027 23:18:14 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	=?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: mediatek: pllfh: Do not warn about a missing FHCTL node
Date: Fri,  1 Jan 2027 23:18:07 +0100
Message-ID: <20270101221808.159997-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798841895; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=6rjXtg5QeUzhHVmyuvjodvljKKx+cYNVeEz+XxjyF50=; 
	b=n6O+MCUsmEcNgcybKQ4pShorB3y3xT3MorWl/G3a9noAMHoWWimBWlpsusYQOqYzGcYhPZD9AkHL
	VIELv8ma4NfbI7MrIqfamjfJ3Tg+sFQ2/ktWYpugNdNI3Oal1rLrSz/R59OLbTIEH0iZPUgFAWDELa
	sYDPENZ/ub4mnVyxut7uSCIRuFSXL1j9xkO7nQk8CYsgfO7UY4cZ9+VTDivfzvAhOEHY0pjMkvYCdC
	Zw8IO2jfOIQQmjhpqaRhYq9rK6JX0q1ri7PjPjsyXUTt44swh/Glge+0N4dfTbMYvgREC13zjaJVQM
	qCU2mwDrPBoDp0kVzs/EURMu/SU4o1Yg==

On the Acer Chromebook R13 (MT8173), Linux logs the warning below on each
boot:

    cannot find "mediatek,mt8173-fhctl"

Frequency hopping is optional. Without the node, all PLLs are registered
with the normal operations, and nothing is wrong. Commit bb7b3c8e7180
("clk: mediatek: pllfh: Don't log error for missing fhctl node") lowered
the level from error to warning for this reason. It kept the warning to
hint at nodes missing by accident. But only the device trees of MT6795 and
MT8186 have such a node, so all systems with MT8173, MT8192 and MT8195
print the warning, and their users cannot do anything about it.

Print the message with the level info, and say what it means. Use
dev_info(), so that the message names the device.

Tested on the Acer Chromebook R13, which now logs:

    clk-mt8173-apmixed 10209000.clock-controller: No "mediatek,mt8173-fhctl" node, PLL frequency hopping is not used

Cc: Nícolas F. R. A. Prado <nfraprado@collabora.com>
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/clk/mediatek/clk-pllfh.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-pllfh.c b/drivers/clk/mediatek/clk-pllfh.c
index ae56d4ad66dc8..b5ce47beb4b95 100644
--- a/drivers/clk/mediatek/clk-pllfh.c
+++ b/drivers/clk/mediatek/clk-pllfh.c
@@ -69,7 +69,7 @@ static struct mtk_pllfh_data *get_pllfh_by_id(struct mtk_pllfh_data *pllfhs,
 	return NULL;
 }
 
-static void fhctl_parse_dt(const u8 *compatible_node,
+static void fhctl_parse_dt(struct device *dev, const u8 *compatible_node,
 			   struct mtk_pllfh_data *pllfhs,
 			   int num_fhs)
 {
@@ -80,7 +80,8 @@ static void fhctl_parse_dt(const u8 *compatible_node,
 
 	node = of_find_compatible_node(NULL, NULL, compatible_node);
 	if (!node) {
-		pr_warn("cannot find \"%s\"\n", compatible_node);
+		dev_info(dev, "No \"%s\" node, PLL frequency hopping is not used\n",
+			 compatible_node);
 		return;
 	}
 
@@ -269,7 +270,7 @@ int mtk_clk_register_pllfhs(struct device *dev, const u8 *fhctl_node,
 	int i;
 	struct clk_hw *hw;
 
-	fhctl_parse_dt(fhctl_node, pllfhs, num_fhs);
+	fhctl_parse_dt(dev, fhctl_node, pllfhs, num_fhs);
 
 	base = of_iomap(dev->of_node, 0);
 	if (!base) {

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189320;
	b=UPkJB7anpkT6ZzNmyp2mud4Rn3Nn4Rs34511Ur0b0Efp6U2DigMaaqF5A8FGgsy8tY65
	 yNlMxm1jzrGD1KZLWV1SQGIplT7Wv6QEd+/fb5tjgpNOJaBc6Lt0O40sjXizDPV3yDfzW
	 3ZKQx93RExVfl1mUYsZGCZ5b55ktvbB8HVayduJRjXFKtwcepLZvho3evut8mCQKXWFli
	 LZPj3r3daNF0Y7sujfazgja7gfyQJn4d4ZKlP/P/u5HYQtWogOuq00IZGA8tY+cwIyB08
	 67p4TbBTPsdxdv+t0aRJ97FacFlo/4mmqwKJdJuwVGpqjFq4B02q0Qy6zBKC0Uk0S/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189320;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NNXlEH35SZnnLmGywzTwWmxXCl66Uu15JWnQrxyvKcc=;
	b=fSFOFyqTgphvONvslptpCMF1SItcqb+dsorvl8kBtigRtmvUT4tXJeXAb9UXesKeCNT/
	 B+LLz7JPUiIMPkSja4zlW4wfmpskZqoQxscPrCjcb1F2G6o63ScVUfc/uqTOngJaSHJuW
	 g9hCw0aS9ZBV0bLDIDZRSXO5rnz1bwAyjOwIlxHCgj8U1u8HIoRhsRAoW0fFUF7+kOQdp
	 uPzr9RNRAo1FA00/AhxDrpz4UJVuKedg0nrHMXUX6xCAP+THX0Im+AU31Rj9KMS4WLKKK
	 9Z6JAVlANlpW50k1tRGvj6XD8yVULUGsvlioes59yf+tZqXt3ktgeFc0qjPiL0GS/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eRcRqUp8;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DA1606A684;
	Sun, 13 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DA1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eRcRqUp8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NN
	XlEH35SZnnLmGywzTwWmxXCl66Uu15JWnQrxyvKcc=; b=eRcRqUp85DWQF8Kh90
	txAKRCSaMe7foouyhumxiMYF918pW9AwPbfci8ejzrfMER26sMlNLFHG0vazM3F4
	mgX7wAoo/WNdc4oNIYLbyZbHwdcoM1SYOkxDJ0zH7KDX88xPpeu/WpUDaV5SFWi8
	apAiQ3rMxArACsSuktVwsOX94=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wC3pjiw7h5raLLQOg--.8283S2;
	Mon, 14 Dec 2026 03:14:57 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: don't enable parents when reparenting an orphan clock
Date: Mon, 14 Dec 2026 03:14:55 +0800
Message-ID: <20261213191456.29032-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3pjiw7h5raLLQOg--.8283S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw17ZF13Kw18Wr1kJryxXwb_yoWrKF1fp3
	s7Jry5tFWUKFZ09r17JFs8Ar1fZw4rtFy5XFn5Ca4rC3W3JrW7Jw48C3W2vF4UGFW8trWa
	qrs8Kw1xGFy3AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi1v3UUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RFKT2se7rHpnQAA3j

clk_core_reparent_orphans_nolock() uses __clk_set_parent_before() and
__clk_set_parent_after() to migrate the prepare and enable counts of an
orphan clock to its newly found parent.  No clock op runs there, the
hardware mux is not touched, yet the helpers enable and disable the old
and the new parent when CLK_OPS_PARENT_ENABLE is set.

That is unnecessary and can fail: the parent may be a PHY PLL that has
not been initialised yet, so clk_core_prepare_enable() returns an error
and the matching disable then warns about an unbalanced refcount.

Only enable the parents when the mux is really changed and leave the
orphan path to the prepare and enable count migration.

Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
prepared during the orphan reparent.

Fixes: fc8726a2c021 ("clk: core: support clocks which requires parents enable (part 2)")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bf..59e18db96 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2164,7 +2164,8 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 }
 
 static struct clk_core *__clk_set_parent_before(struct clk_core *core,
-					   struct clk_core *parent)
+					   struct clk_core *parent,
+					   bool enable_parents)
 {
 	unsigned long flags;
 	struct clk_core *old_parent = core->parent;
@@ -2189,8 +2190,12 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	 * See also: Comment for clk_set_parent() below.
 	 */
 
-	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	/*
+	 * Enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set, unless
+	 * only the software topology is updated: no clock op runs in that
+	 * case, and the parents may not be initialised yet.
+	 */
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
 		clk_core_prepare_enable(old_parent);
 		clk_core_prepare_enable(parent);
 	}
@@ -2211,7 +2216,8 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 
 static void __clk_set_parent_after(struct clk_core *core,
 				   struct clk_core *parent,
-				   struct clk_core *old_parent)
+				   struct clk_core *old_parent,
+				   bool enable_parents)
 {
 	/*
 	 * Finish the migration of prepare state and undo the changes done
@@ -2223,7 +2229,7 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 
 	/* re-balance ref counting if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
 		clk_core_disable_unprepare(parent);
 		clk_core_disable_unprepare(old_parent);
 	}
@@ -2236,7 +2242,7 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	int ret = 0;
 	struct clk_core *old_parent;
 
-	old_parent = __clk_set_parent_before(core, parent);
+	old_parent = __clk_set_parent_before(core, parent, true);
 
 	trace_clk_set_parent(core, parent);
 
@@ -2251,12 +2257,12 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 		clk_reparent(core, old_parent);
 		clk_enable_unlock(flags);
 
-		__clk_set_parent_after(core, old_parent, parent);
+		__clk_set_parent_after(core, old_parent, parent, true);
 
 		return ret;
 	}
 
-	__clk_set_parent_after(core, parent, old_parent);
+	__clk_set_parent_after(core, parent, old_parent, true);
 
 	return 0;
 }
@@ -2483,7 +2489,8 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
+		old_parent = __clk_set_parent_before(core, core->new_parent,
+						     true);
 		trace_clk_set_parent(core, core->new_parent);
 
 		if (core->ops->set_rate_and_parent) {
@@ -2496,7 +2503,8 @@ static void clk_change_rate(struct clk_core *core)
 		}
 
 		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
+		__clk_set_parent_after(core, core->new_parent, old_parent,
+				       true);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3958,8 +3966,8 @@ static void clk_core_reparent_orphans_nolock(void)
 		 */
 		if (parent) {
 			/* update the clk tree topology */
-			__clk_set_parent_before(orphan, parent);
-			__clk_set_parent_after(orphan, parent, NULL);
+			__clk_set_parent_before(orphan, parent, false);
+			__clk_set_parent_after(orphan, parent, NULL, false);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
 
-- 
2.56.1


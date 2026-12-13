Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202308;
	b=uRwPLQdBrbrAeGIMKCNSXF3A1xZytpUEIfFoZA/wLc67fcHDYRiPG30edWcQoiayYUaS
	 dZCEoVSYOhdOLtemA0ITkymM9Uoo+6lMXmc4gO9hkoS0P/QOGcct21uZbJf+omTbzXaDR
	 a1oQ8S0f664zf3e7rk5G3vLstkjKdqc0D3I+60I3RxCq1siknp2aEGC8UC4dIs/xCV271
	 kueEWJH/u0XiapoPyms1y3iAa53jpnWjl+uZDCA5hkBwvnLxkWm4+mocVy2bUuzkQy1C8
	 VWqrd2Ha5U/cgYFQQITER5KcUxIoWeKr8FiX2D6oDWQuS22RgpHj5VRum4KZzSB8I0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202308;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uk4SuiZpe28OYDhq899y/FNYuTc1/dhKGQvmy1eAmBk=;
	b=nz+pqNSvyB0fv3p0mL5FgcNhImy/GoVi+jHPhbkfoAAmuGxVZDX6jeHvpKcFKOPZVwO2
	 BQ8lV6rNL8CXJUis2mO2mT/EoEQg+9LnglOuIk4yjsJWGdrvOLdHiQ6IexQlPQrwz0YhP
	 MoIgPCcNyo/sPY2JEqki5L3+kDxFQzlTdf9PDB5rXI+vwgAo1vWRe/s9EgUYx2j6lBdo9
	 +/IVuCWOk0lHY3K1UAGT2LhVf8Lvj7Do9XLVjvQVD8zWgwj9jy9XFzRNQOwKKsFNuCXHO
	 3j+hGZ/1Wz61kjZSE3cKICC/iSNhbMIzcnI8V3R+77PWJjjLSseljkXh3onSYH1jXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wi+Wnbxy;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B65606A31D;
	Sun, 13 Dec 2026 22:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wi+Wnbxy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uk
	4SuiZpe28OYDhq899y/FNYuTc1/dhKGQvmy1eAmBk=; b=Wi+WnbxyjYeuvEx+TD
	IkXAb6+7FaL2YKri4xQakaQhCwC3eSuChRXzg0K1S12BzcOQH0O7I14Vi75VkkV5
	8tof2NRO3SwXmxb/9apUcIhWVZ/Nxd/E/YKyDb7M4jFvcSZ9yXxNvIqy30diY5ir
	vaLfQkdHlAV9NuYwk7fLgnLDg=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDXP5tsIR9rekGINg--.56611S2;
	Mon, 14 Dec 2026 06:51:24 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v3] clk: don't enable parents when reparenting an orphan clock
Date: Mon, 14 Dec 2026 06:51:23 +0800
Message-ID: <20261213225123.31059-1-zy349931@163.com>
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
X-CM-TRANSID:_____wDXP5tsIR9rekGINg--.56611S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw17ZF13Kw18Wr1kWF1ftFb_yoWrKrWrp3
	s7Jry5tayUKFZ09r17JFs8Ar1fZr4rtFy5XFn5Ca4rC3W3JrW7Jw48C3W2vF4UGFW8trWa
	qrs8Kw17CFy3AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piID77UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gwGC2sfIWxSrwAA3v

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

Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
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


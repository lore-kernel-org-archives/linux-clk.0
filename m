Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182241;
	b=2oxpje7WeKSYw3wlnagAR0OlQXLhOVndsCsm8eqsUn2PqqoAwIOxUAlL5TA4hwqRzauD
	 Pcp5dH2WIgY/VtvjrqBtLxPOwQxqBo9ZN8gl9BtgsIfg0EqpaLCiZI40Ho4ImQwHrSe15
	 DbGYj403ebNY1PTPIP8U9aBLD4q8nQrA7KN6pn05j/CNGx+LtvTtISzR1sip+J2X10Zfh
	 Qc/8QaDrMKl3wwiQO4tMudzQtgLDIWNgRq+Pp5AfN+PYlu2f8zDQo0GeIwpbTrNeM88YJ
	 nsqs0uGe4eqWAIUzf0UeAxLcts4tyIfTAO8jFl/FeouRGbm3lKpEh3M2kvtipq+5JKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182241;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MCjg9SWuupOz32GMPTIyvM4efzKSElyVYvZ3/oROmGs=;
	b=hIyVoZoSh6yaXy9BVhru6aoLlOZjYYC45O4yM5mpvdc7V5niLwckizYnWNdN+asz4g4X
	 iWSg/5d7YIvgh9Mq9b9DYc7YQnK8WmoFLD8RvkONjA4LsCoD0c/a32dGuVdajzMhfnbmF
	 NvlP6mA/m1MwIKo7P/EVww5bYfNrPakK1O/mmoIQuBurtXxZLbJ3ZHpR+915SrYwVdR6O
	 rKV86Syii8p8Rvhv9gNf5ft27a0SjduQpE2Gg5P+NGbC9Rj/s17iPgY9364iz9x9peCHo
	 FLwGSqOV22KwBWCij2oreZiMRY5KYRLjKMUkl0N0A7mAzk8t/L4o6r/zxyPYD/zUTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="kitG/Db8";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E22E606A6A4;
	Sun, 13 Dec 2026 17:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E22E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kitG/Db8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MC
	jg9SWuupOz32GMPTIyvM4efzKSElyVYvZ3/oROmGs=; b=kitG/Db8NtpUxy+mq5
	6Hz2HFjFQD3k6FI6szgs9ygxyL/1fnYjN+dw8YXWc90Q9lpvo74mL3xD9o3hbBaT
	LRwTeSFbHAxz6afOiZcqWfZQdQDjKsCaVPZ2g4lGT+vsCzD1QxwbYtBh/isXeopa
	4ff7L7B/jPp96WBDOGJX2I52o=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3f40L0x5rdgadKQ--.55366S2;
	Mon, 14 Dec 2026 01:17:00 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: don't power up unprepared parents in clk_disable_unused
Date: Mon, 14 Dec 2026 01:16:58 +0800
Message-ID: <20261213171658.25754-1-zy349931@163.com>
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
X-CM-TRANSID:PCgvCgD3f40L0x5rdgadKQ--.55366S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryfGFy3WFyfGFyrXr15CFg_yoW8Wr4kpF
	Z3JrWFyr4kWaySv3ZIqa97JryYqw18XFyrJFyfWay8Z3W5JF97AF48tay0qFyDXr4xJaya
	vr17tw1DCr1UJrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zExhL7UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QxaX2se0wwMeQAA3-

clk_disable_unused_subtree() enables the parent of every clock with
CLK_OPS_PARENT_ENABLE before checking whether the clock is unused.  If the
parent is a PHY PLL that has not been initialised yet, the prepare fails
and the matching disable then warns:

  dsi0_phy_pll_out_dsiclk already disabled

Skip the clock when its parent has not been prepared by anything: an
unused clock cannot rely on that parent, and forcing it up during boot
cleanup can fail.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index ab6ef4c43..bdcb97c88 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1548,8 +1548,17 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 	hlist_for_each_entry(child, &core->children, child_node)
 		clk_disable_unused_subtree(child);
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
+	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+		/*
+		 * Do not power up a parent that nothing has prepared yet just
+		 * to look at an unused clock.  This can hit a PHY PLL that is
+		 * not initialised yet, and the clock is off anyway.
+		 */
+		if (!core->parent || !core->parent->prepare_count)
+			return;
+
 		clk_core_prepare_enable(core->parent);
+	}
 
 	flags = clk_enable_lock();
 
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182238;
	b=o2KtPJbz8wOJMnW1q4fPxSZyRDK5EbPWft0H+n4uDKqjUaLxX6tkSJAAVHstUoOJ9RT5
	 2+jbB7WEy4JuDfiIH5JujW6kQOeCRo4P7gI6zEaXYOR5yysCUyA+Nhk9mKderSpFVnXHC
	 DcDUgDBSwKnAg1meEN00KIqGEJtdr3g4Uz/bWMW06TE/HuPV+1FTD9Esmr10lVk48iq3V
	 pMdwFxw1CyIdcXSkPxmWPtjk8UVjxc6cvXy+OdcVxoH8TQpafudj1QVdeoHWIyDoOJSrR
	 Xp3Ub3tqG62d/xPNFVokbNr3j5/JuLcZ2a+jTsIvVhu35S212YnWrezSZ6yUDkNfQzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182238;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BW+SOdvYK9FW6NKZGjZ0voR0CjDBaspU5lKqNW4o59g=;
	b=42cNTXaQr3xJyu/ldPuTSCuBp+fwIWmrj7BzHYA1f7FyeevsW1jTzM3nisN51n2pxq95
	 uaiTiReJn5gZ1jmKw04PCVVr0rQC9DxMZG8FWcsIj0k8TFiqt54tITtRPCZQsFcAO7Q5R
	 CAF5xmt8jBOO0YInFpbmI60/iUJMUHpmXEZ/uKlfYk8iBJw8OPj7G2rvUdtnV/EZXZFBD
	 o7vTfPt1lCo0qBERoPm0Ctj20sATsVnBwPqf7jaSAFszX7yrQlr6G1nsQSyeDCToZZg1W
	 k7xikQmgzNsMx9bX7VqzQlpzWZSpy8hAOfEdnwM0Qfv3aOo9xLXVMdmjnz6WndwnJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GEbPN1Kn;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C823B606A6A7;
	Sun, 13 Dec 2026 17:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C823B606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GEbPN1Kn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BW
	+SOdvYK9FW6NKZGjZ0voR0CjDBaspU5lKqNW4o59g=; b=GEbPN1KnifzDZly56b
	68vL3FSNrbVbN4KviOUHeUBsMSEbc8Y/gnAJukKHrHmfrpaq5yuXxstfDJeyZxvh
	tL2/FqdF3mkd5qncgn7v8p7jPdc+5MsRh54O8dGf6NkHnR3xngARteOBdmBXZzod
	vcPfvnKHp2rIOWfkNyxIH4HhU=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3lyYA0x5r+qfOOQ--.39004S2;
	Mon, 14 Dec 2026 01:16:48 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: don't enable parents when reparenting an off clock
Date: Mon, 14 Dec 2026 01:16:47 +0800
Message-ID: <20261213171647.25490-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3lyYA0x5r+qfOOQ--.39004S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw4rtFyUZr18KFy7XF4ktFb_yoW8tr45pr
	93t3yYyF40gFWFvwnFqanrXFyFqw4rGFy5JF93Ca4rZw15JryfAF48CasFvFZ8ZrWIyr4a
	vr4Ykwn7GFy5AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zE-txDUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QBXXGse0wALvwAA3w

__clk_set_parent_before() prepares and enables both parents for clocks
with CLK_OPS_PARENT_ENABLE set, even when the clock itself is not
prepared.  When a clock provider registers late, the core reparents the
orphan clocks and this can power up a parent that is not initialised yet:

  dsi_pll_7nm_vco_prepare
  clk_core_prepare
  __clk_set_parent_before
  clk_core_reparent_orphans_nolock
  of_clk_add_hw_provider

An off clock does not need a running parent just to change its parent.
Only do the prepare/enable when the clock is prepared, and mirror the
condition in __clk_set_parent_after() so the refcounting stays balanced.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bf..ab6ef4c43 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2189,8 +2189,13 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	 * See also: Comment for clk_set_parent() below.
 	 */
 
-	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	/*
+	 * Only enable the parents when the clock is prepared.  An off clock
+	 * does not need a running parent just to change its parent, and the
+	 * parent may not be powered up yet when orphan clocks are reparented
+	 * after a provider registers.
+	 */
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && core->prepare_count) {
 		clk_core_prepare_enable(old_parent);
 		clk_core_prepare_enable(parent);
 	}
@@ -2223,7 +2228,7 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 
 	/* re-balance ref counting if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && core->prepare_count) {
 		clk_core_disable_unprepare(parent);
 		clk_core_disable_unprepare(old_parent);
 	}
-- 
2.56.1


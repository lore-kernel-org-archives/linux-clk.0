Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383583;
	b=MH8YpzvZkJmv8AMnqE/FaiCuTMKf46KTsd9rYIdq7C+GtJBHp8Zl8U2oskA+Nh+voeuo
	 rBkLpnpVWtonhgxQlxwYAg70FSQdy5zYvXio/YwE0GyQnjUJqyfhosEgZfUpc5j1f//pk
	 G0WmJT13MU+efTWFD1xlHYnETkQAkKWlQktnRTE4BEWGrKlJG4jjhFW0kY1qmkRiSrgEb
	 0ORCx4s+Usav0/iFPHRNOki7mDTfRIW6h/gYEEsbabK9z/8yVBKnwl39NNeB3IHmnAKR2
	 2poEXRc1Wy2oyvU+jWydXEHfwf96M0cz61kSoLPNLcCtvOBGP7B+i8dAS6nsMqX9SnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bs+JvgbYyV81cQqUd9nGVBff/Ia4IAYEZ/8XA1FvIdw=;
	b=iVvVZRgkfj8ixbkeAHULlbAJe8m3wdcLSYzhnPYsWMRyJjpwz6IEKJ5I60GuAUv5Rnh8
	 4FSW89qOUaKQlYRDU0euJgJZ69tboFAjBevnNFf84j1GIdKfBvbU/5wPgVy4d+ypH7il/
	 Pc9Flao7GLkhKRs2N4jTGJRdKViXDH2xaN0Trn/Bpc/IK8GL0LD1nuv5lKolmbwdFX0ke
	 RBwWd0kSUH6DR1NIDq7/6Q1wTnIkQHoRYTDR2jWNsT2oa/ienmXJJmGJPLuUtAZhzTyrp
	 avQzSERuQ5f5HFmfFHN4z2yeQOPcMyzYwv016Tb+REykm0jk+7I6GCKJuqER7BK0jIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQQhnjml;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85A8606A33F
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85A8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQQhnjml
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4d7034a99a9so981384b6e.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383582; x=1797988382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs+JvgbYyV81cQqUd9nGVBff/Ia4IAYEZ/8XA1FvIdw=;
        b=NQQhnjmlsp1TRHmPGWEpmT0qpQ18/VH9HAHkT7w99allZ5DNMGlIXa0Px4oJ27AVIt
         47Xt/f9ysVrgYn4MKPHkjbsz5vRuJPReFGmNbmigJ3vNEr6T+DF1rUv0nd9w9IE8XAzF
         EBXkbzrN3aqCrBxyARhg057q1t6DVclGHI217Y57yPCOAjjeI2pImdnkP45apq/GAbdH
         wesvVWctnzQgZsTQY/glpQO0V7UWitvV/QZCYDt68jt+Ub3oH7j9kNogqbgpJXcZvvmN
         rK6ew+FJb9BInmQe7J5P77Vt+b0dLTgsOqh3spgsH4JDSx/iBR41B+rwU9xHYB/Wf+UQ
         dvUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383582; x=1797988382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs+JvgbYyV81cQqUd9nGVBff/Ia4IAYEZ/8XA1FvIdw=;
        b=BIwgj8c+c8N3Ajgu3zguO6y578Gh77ZPr1uZPQu5HrOaHCnECDWXuxuCEqyKJU+AwG
         iD+qDnd6IKkUylMflS8bMsCqsch3HL6gIOAxD122iXH+zeHyBru2LIPAQ+4V31rzrnUR
         xsR2Rf+Hfb+5OuuRzDmol8j2ixIbPcaIbiQQ8Hi5e/UPj5dVxrUm86NM4jwcvbTL1qeo
         jUKHG4ULm2AXCPtHwJEa0w41aEiE3Zb+38owoNMTCcxluZzYaTUcNA4vUtR2MN3GtHCU
         wR1+Da5a8s2CvVn/RyYNY883MvZrDvYSxf07yrOHLkhlGENAhoSYkYx1HJzXk8j9ocKj
         XmBg==
X-Gm-Message-State: AB4q+uG/JJewnz4cKw0RtODt86GG5hjnFb71u9QTpI0H90xYd50/9itj
	uzfw+irEcmJe9ZFWj90YospGMxVoI7PUBjoe1N5ldDS8lOEbq0XubbDY
X-Gm-Gg: AZFdTZfTbf5JdJYYG61ZPDvXHVnEiEvcEznBS3nFHQQObgaaw6RDhDqNaVsIHrx/ehX
	LPQyI0iHRa/pF9tqoHQzxxpRQoK1jRAGhCobmfMEATj5GEmD3YkN3Px97/+OrqnGxuHFO0OaBxz
	SWFPhG5en6r/SpXTW0ax/ax8i+8J+M8azQ+ICJfN1G/d2C/dQnksgo99LmN3V6Q9FrlKS66hwQT
	eVYqDprNb4wBe5Y27e1FXP0zyhR4GBTK10vx6w2+Nm2/4DDNs3KHEdf2qrbp5gTKVu8/FjCqDDA
	sl6hxj2uYxhJPvyQlSwmAWGGVASvz36MUyeUx2yDgFEzU0/hblTLwKDTldzttDqStC1VeeCzm2n
	4fOOmCwqaFSIcxlNISug0voPvzltcs/Bs1BAoRYldFeD4EfHIxMzJN8twqGfDTXy+fTtnUNwTuQ
	GnyPM3qL6L4xmeRUoGUDzviWnJTiGprg33KRXug2qOfM/w55ztyO0oJSW2BTe4K/Py6tL1mketd
	Pw9e+RufgveNcd4XEb7soWWq7RTdeOOpDJBFGJEJj9wWOGrVbumVvPCwqbj2wz8DGg/kIap94YQ
	aa5P6RK8ikB+irBShYZvMZXj7UUPf46FlLeuAvKYV2Va4mosn6y5WiQMN9tps8gXf6LbQ7Tb0iX
	jPHl0d1L842aLQkUXN5l/lueQPPWCWC05BJc+4bM/5KzjszJp/k6WDBvmdq7Vwk2mbrip6j6uqP
	wvK8WnURzpq9NmHaBo++t1OEkWf0xxWawf8PdYG/1PyBE8tn7unuMynadqvVukEJ2Cmp+yS1xYk
	AE=
X-Received: by 2002:a05:6808:3028:b0:567:fd8f:403b with SMTP id 5614622812f47-5824263e0f3mr624850b6e.42.1797383581664;
        Tue, 15 Dec 2026 17:13:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:13:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:30 -0700
Subject: [PATCH v4 19/20] clk: Keep notifier chains on the clock they
 monitor
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-19-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

Each PRE, POST or ABORT walks the global list of notifier chains under
the prepare lock, including chains registered for unrelated clocks.
Aborting a change repeats that scan for every clock reached by PRE.

Keep a list on each clock core instead. Use an hlist so the head costs
one pointer per clock. Continue to insert new handles at the head and
keep each handle's own SRCU chain, callback argument and priority
ordering.

Move the notifier and lifetime counts into alignment holes to keep
struct clk_core in the 256-byte allocation class on 64-bit systems
without debugfs.

Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 41 ++++++++++++++++++++---------------------
 include/linux/clk.h |  6 +++---
 2 files changed, 23 insertions(+), 24 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 1cbc5c0d63c7..3d4bf3448753 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -42,7 +42,6 @@ static DEFINE_HASHTABLE(clk_hashtable, CLK_HASH_BITS);
 
 static HLIST_HEAD(clk_root_list);
 static HLIST_HEAD(clk_orphan_list);
-static LIST_HEAD(clk_notifier_list);
 
 /* List of registered clks that use runtime PM */
 static HLIST_HEAD(clk_rpm_list);
@@ -87,6 +86,7 @@ struct clk_notifier_change {
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
+ * @notifier_count:    Number of notifiers registered for this clk.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
@@ -109,15 +109,15 @@ struct clk_notifier_change {
  * @accuracy:          Accuracy of the clock rate (parts per billion).
  * @phase:             Current phase (degrees).
  * @duty:              Current duty cycle configuration (as ratio: num/den).
+ * @ref:               Reference count for structure lifetime management.
  * @children:          All of the children of this clk.
  * @child_node:        Node for linking as a child in the parent's list.
  * @hashtable_node:    Node for hash table that allows fast clk lookup by name.
  * @clks:              All of the clk consumers registered.
+ * @notifiers:         Notifier chains for this clock's consumer handles.
  * @notifier_change:   Saved rates for the innermost PRE notification.
- * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
- * @ref:               Reference count for structure lifetime management.
  *
  * Managed by the clk framework. Clk providers and consumers do not interact
  * with this structure directly. Instead, clk operations flow through the
@@ -137,6 +137,7 @@ struct clk_core {
 	struct clk_parent_map	*parents;
 	u8			num_parents;
 	u8			new_parent_index;
+	unsigned int		notifier_count;
 	unsigned long		rate;
 	unsigned long		req_rate;
 	unsigned long		new_rate;
@@ -153,17 +154,17 @@ struct clk_core {
 	unsigned long		accuracy;
 	int			phase;
 	struct clk_duty		duty;
+	struct kref		ref;
 	struct hlist_head	children;
 	struct hlist_node	child_node;
 	struct hlist_node	hashtable_node;
 	struct hlist_head	clks;
+	struct hlist_head	notifiers;
 	struct clk_notifier_change *notifier_change;
-	unsigned int		notifier_count;
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
 	struct hlist_node	debug_node;
 #endif
-	struct kref		ref;
 };
 
 #define CREATE_TRACE_POINTS
@@ -1976,19 +1977,16 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	cnd.new_rate = new_rate;
 	cnd.context = clk_active_change;
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
-		if (cn->clk->core == core) {
-			cnd.clk = cn->clk;
-			if (msg != PRE_RATE_CHANGE) {
-				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
-				continue;
-			}
-
-			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
-					&cnd);
-			if (ret & NOTIFY_STOP_MASK)
-				return ret;
+	hlist_for_each_entry(cn, &core->notifiers, node) {
+		cnd.clk = cn->clk;
+		if (msg != PRE_RATE_CHANGE) {
+			srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+			continue;
 		}
+
+		ret = srcu_notifier_call_chain(&cn->notifier_head, msg, &cnd);
+		if (ret & NOTIFY_STOP_MASK)
+			return ret;
 	}
 
 	return ret;
@@ -4587,6 +4585,7 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 		goto fail_parents;
 
 	INIT_HLIST_HEAD(&core->clks);
+	INIT_HLIST_HEAD(&core->notifiers);
 
 	/*
 	 * Don't call clk_hw_create_clk() here because it would systematically
@@ -5033,7 +5032,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	clk_prepare_lock();
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5054,7 +5053,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5089,7 +5088,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5098,7 +5097,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 			/* XXX the notifier code should handle this better */
 			if (!cn->notifier_head.head) {
 				srcu_cleanup_notifier_head(&cn->notifier_head);
-				list_del(&cn->node);
+				hlist_del(&cn->node);
 				kfree(cn);
 			}
 			break;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index b1c103e5af73..c0d48f8209d3 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -45,8 +45,8 @@ struct of_phandle_args;
 /**
  * struct clk_notifier - associate a clk with a notifier
  * @clk: struct clk * to associate the notifier with
- * @notifier_head: a blocking_notifier_head for this clk
- * @node: linked list pointers
+ * @notifier_head: SRCU notifier chain for this handle
+ * @node: link in the clock core's list of notifier chains
  *
  * A list of struct clk_notifier is maintained by the notifier code.
  * An entry is created whenever code registers the first notifier on a
@@ -56,7 +56,7 @@ struct of_phandle_args;
 struct clk_notifier {
 	struct clk			*clk;
 	struct srcu_notifier_head	notifier_head;
-	struct list_head		node;
+	struct hlist_node		node;
 };
 
 /**

-- 
2.53.0


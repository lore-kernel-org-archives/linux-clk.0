Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214671;
	b=HTV+8KmsUatsq3FQNK6iPLgfTvLy5Ec2Al61RTrOezowK3+RIkgeMjtwsgeA10/5mjL3
	 wClihXSM/DwrMIes9IFk02df6/6Jx6oYByQT7hLPNut47nOKFye5FkJJw2aoEPVi0OrBe
	 7Lfibp38+B5Qk5c7oYu5B+wdthy+FrdJ1ptNCHGRpYhPzlveUVSYAWE8R86ei91hkOKKB
	 dUf1tjL8AUi2oyXVqGWt+TYVH+ur5HCqJjte82nSff5S69L7NpFKVP95v7oB0voC5dl7i
	 4bnAZpq38WHNdRIT/wbuN3O8dwvdxXe785BqOFLBQtLczXoIZKI0D2yHJM/ZKxj2mXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
	b=tUplCPyuLvtJwxbCvcE6xWYJPfFw3aIRcgRSf0vywjA9YtHRCUI2VRXrQcHr+5OhHfMO
	 p7wKqoJoYxvZGax0vZ/DvxX0u+2f6+UpnDEGy9o+rMfbLMj4R53WT/tgkkcNydda2cANa
	 M1lwi9U9odOIusMdXN7J8fbjMnEE8zWyB2oA2t5fN9XtzLKBRyurPZV9LHCuAlXbMGeGy
	 SZDqcF3zn+sWg3hLFpHGSRjhk7pOrfTe5uB+RUXkocAFFgRfdQM9eSNRp9PwbNuQpwQZ8
	 2XhvN2qt+w2K2c9H5UW2jhnnlSt2XwXNrLdAX5ianrSxZp1fGvSY5a79MfgbxSqQ5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wi/4pTsL";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2204606B424
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2204606B424
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi/4pTsL
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso1098142fac.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214670; x=1797819470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
        b=wi/4pTsLg/cO0Lty0XN84wn6UD9FNwNOn25SPdOpni/OYNG1tI/+P/IjgenVL9J8/X
         /cKImXsyh0hp0fzjvKJSqZXEL0bDuwaKo913R6hCdDjDs9JOBNyXcUNvof5QwcDCSRwC
         nyAV5naH/kwH4HmW6+uTkYGwO0Qvurh5/jb7ephQ1dIkQDDgxiWgepy1nzIMURjfWVVo
         ilDwX0THN3vUn9KLLN57qB4fsruiPTMq5FaQPCsY8GIVRvm/ZWleWlf9jA4uuuhochSy
         gtUv4FJgH1ahH3GZmm7ECB4IXq2DXXUuczjyegP1KqIFbtzxzLZj1vGu53yAjfx6i4Et
         1pIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214670; x=1797819470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
        b=hL4egz9Wjw1sJLAT87+kejVO2lp/6kXnY89Eg6zAGEBawLoVVa3iFtygmS/Z07YoPB
         j4RaqE3J6xpM9ERi+AbNZ/tIrNzjagVpPDMxHrRvPLnzXWj1MLpOEm/PO8+YHmv4h/KK
         Yr8HBdlCRIpAUIbuwPKjywBEWREnBUn6ntnfA4U129qJdkrD0my2lbuT7hV8gWzrcVvQ
         DB8p9Yz2RjtK48CkcUJ06BYrib+q6knv8WLs10n2vala67XWFoUIOu6H6A8sWRA4oGgY
         l7PyNppsznHwLBAFlPtz0bLjdCNYAzFLJphrc2zP+gT+zMqxjUJK1xITcE0RQK2m7Tsw
         pJEQ==
X-Gm-Message-State: AB4q+uEwB437LdtsAXhg+NhCR7lY+Vl/yssBCxr6vdFE7HYOEHo86nEx
	hYl0NPtLw3+fb9wt/6tLFZ0bPvTBtSztskytO0ojyNuUKazvvMwtFtz6
X-Gm-Gg: AZFdTZdbunoJlK3/Pv71lC8S/tSdoAVPZIwyejs6M85IH5W2uUzr1F62fHkUmTzJpTO
	532Z7p55bwJzHl/H2X5MJp73f8xYUbgfrYLBGJgHnxHDCgpZCsh+HEULT1xUpoNTYFKsYbHPo/8
	cDsaqdcyh5vM6XKSwO3KygLBEC3LmdB53fs82mNyGjZUOtkg+PtOAZkNthDcXRcpiq7kYU0QQWV
	LR/B0FkuMNk5sw5F2LQT241w+RbaAPVFVmhf/nSV7HDilL0n06nsYGpqBFAiP/2oya/dE2pYUUJ
	ykUgxpFD8+mojXYADDiZdqfV+mFanxGjzdnF7vADTvzIXyoyZVAwVEy6MQyrUY2U8IElu68I+i6
	i061IrwGncrPk4nDQ8lwKOdmFwnknZop7sRgneAkHxRs6rWRhFPb879lQRFTghgs3Fr+ezKVPAL
	BjSyEfZ8GYk55QMYg0IO34eAMjpmM3CBB59oYtETIF7CqWG1ks/1O1BSHconQNWaFljLA6NW5yF
	vgBdotqFSlez8pf5AwBo0dmWLPW88aRp0MjkwUaTekol87GRdJzbrXPZLtWPXkpBLbGE9iPv8cg
	zH9RZmoe7QUXAz25JZTAsIozZBxtqvVafuoWRK6bAD4LVJex5/qmTG687xaiRbH14fv9l1WpvYz
	qiaq/4WWUxODfDylQOBo0VCLq+oaiU5ZYTD3HhAlHbuby5OZpWqcQC+mTKcDFqAQ+oFugdgSW4b
	LnQtAnkNFA8v70XBFbQBrmdiWaspyVEVsHRzyW/FZlsWHOiK7fcOSFh8quoPY+EXKHwmyfdb02I
	aQkVZVoJvKsbT9SuX3Uo+a0FA==
X-Received: by 2002:a05:6870:eca6:b0:48f:e22e:7f8d with SMTP id 586e51a60fabf-4fe2c4a6e6bmr5808759fac.46.1797214669709;
        Sun, 13 Dec 2026 18:17:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:17 -0700
Subject: [PATCH v3 18/19] clk: Keep notifier chains on the clock they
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-18-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
index 1e656c87f060..58d8da73ad97 100644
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
@@ -5049,7 +5048,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	}
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5067,7 +5066,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5103,7 +5102,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5112,7 +5111,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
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


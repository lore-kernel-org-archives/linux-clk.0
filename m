Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720136;
	b=HbggaFFB5M4+fmbaTkfcfj9FWJf8ACSRGGsQJ7gaAHS6SYBc8AUAoRsaRHt/z7SMtsd3
	 QWWCLa6S+pymAesPzZzVVRrtiR/kl2ZOUG2jI0ssHozkRfqtkuRFnkGGobB1sR5kO1ngB
	 KqovZKc+LfLmANRRRrZLo/6WYps8QSGBcgMg+xA3mJpveqT4abd3XLS8QXH/qRkUkLwYZ
	 5WS92J5q2dVIMlHjtjM5iRM9zLfkrffKQkQSeH76kXJ871P3oVsTC8rd8XuVZVMkPyx+l
	 aPM8I55Wjn/YBpwwjTzf5BCMKrxEcVv+Yd+S/vLYDRM4zktrFsnDCv/rATvBr7nqG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2PtdY0yn6pTGiXgq4YYqtk4P5QwFOFeraJxHDe94sKQ=;
	b=iqZFa6Lu8DZlnqqPXMEm25oT63kUgV8ZopIcOSHnkplVC4BW3D82W+e0/t3aB0b7IHWe
	 ITAPXpCfoF85ZMbFjwIE6b/GmWxZjbkHAWZMECQJd7tZuLyjETTUAQO3g+t/hZoBZ7EuY
	 FlU50pgVca5GVknb9aOpLR66pg3h5SB5fdrdvlPoBv+H4CmAVwrNJ0shVnzQMAbL4TNKB
	 Ht93ZcL0JS15vte0QVlDFFuj1QAowRbQDzmqDABJHjmde3dZbtfXERQjtyV8wU30T0cBW
	 0gYmvcCuMMuWmjk5Am9nllh7KJnPXEdoI2ImuNMsRDvkMkL0Q8/kz4klMLRizAkdGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdj+LQ2d;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C67606A6B8
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C67606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdj+LQ2d
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-512d4493c85so207830fac.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720134; x=1798324934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PtdY0yn6pTGiXgq4YYqtk4P5QwFOFeraJxHDe94sKQ=;
        b=Kdj+LQ2d2wCgZVM0Wtf/qlAT8tF1JrPDSWLYp1bvnnxgHYns3V1JJG6krbh4iwGSix
         5P5urTzzJdXX81+tvg7e0cE8XyjKiBVRr3eOzGmKcXtU0bDFR/5Wg+9dJ6A/JtXgevfP
         Dcu5uEHH8kTtJoEbGvWVnKrD/qZeDFCGimVGRy1a1iSx7rCC6aQT/qwFgcEE71STUhLK
         oO0waIQTwzJMEC0eHVmlTt9YYV6u7GqE3lWXwwpmOXcnTyqHgnoKSGRutxpa4v7+2Ddj
         sBTxKplpSQkiX0sGD8HK7bBMEXifxznN3LmLUI9oi5wfioESLNsvaavuomu+sPv/fstl
         NqyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720134; x=1798324934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PtdY0yn6pTGiXgq4YYqtk4P5QwFOFeraJxHDe94sKQ=;
        b=OxNz1w/C5S4Asaw9d9HqReNrifOL/ezADUxuXNEDCjmA2aE+MkxU7wHoxsJ7KA+Xvp
         gOmKfnCYpv1ke8C4XqHc7nclL1FLMJ3zZhotNzAbVMYCo0Jxm9gokZUd2PlaeW2kMR82
         KejWBtzmaqoXeg6hf/97Al1/cNur6E21PFtLg/L/nyqnW5PXvHznqMPPKuMoIcp1Eoo1
         7Hh022pmWe3DzTvFlEBk7iALEfVgvKz/cW/lL7CPlTYLCCn5pIM8z0JSG4TnsPw6QTwu
         nbKFX15Kgzh3hWEWoBIEzMPl0XaUMr6HpNsNHRYxmtY/8FAUkZ5vqUYogB4yJKCV/1Ta
         mj+A==
X-Gm-Message-State: AB4q+uHWmtqgrvJlsMk6NWG7wSeGzczXlu5+cM/bKU9RL/g+JEBZvBT0
	oowTlNAMADHwzJm/MfYa2r3qPxLH9tYpAuT/gOgOkV6B7hRjEYXs8Znb
X-Gm-Gg: AZFdTZeRqQ3PEcEd6Eb8sWLEyTriRzXNOWZ0q6vB/IBA3+GID+k8AyCc4Px2CnNdphR
	xpy2DeiBYRiuxfGcv6+iRBmiV1aWK8gX7B/st4PcyEUnJZtb7K82YS5K0krz/0dvXo4l2vCfwsF
	TQceLTsW0AKZciewI9l8wvu2U11dD1wxpmHRGwckZxP70R3+l70kLTVdnsicOm7Tr11lCvaEW7f
	gnDwOq1ozTVIi/7JoOccpMv+QBkuw9cicc7XRpjr9h/N1saZKlvB7QX7tgwqFtWf3kSgUju+ure
	OXjp8t8+YK+Md6PTHbF5MenrFVpv7i5F17D9H6k+QzaFZHzE6WfVOHw2spgr+rqDMXim8Xot5NF
	2GhkIwzeBEFNAmcRhPODdDI+pC3zJpPhe7bdwJf5LMg37S5qy2PZxk0Mm1kSwJHJUaVc+SnZfUu
	OgVCHYSzzoeiCHNL447qkWu6ZzQHOaWAkwvo4BbLy8OjoWqMcYHHmDkOecRXQQZqQ0hBP5lmmCS
	zPz37SfGPpu1+/xkbi9bG6KKB0RALYMe5xtQ4hwm8C8ETdH4ggeJvKsmFWi0NFNYoyhnYBXiI2Y
	WcDLN3yei/iQ9oqzxt9i3qdrJ5BDKCddoflQt6z10X0qr1MMzMa+Yaq6dm9maeBwAG8IH1YNyWj
	UEV9Dil8ePfuusrDKwoNhdbPMECR0JvE5E6HKAFs+x8OLChcK340eJM/BIi3ZYbaa6ckkeZ9c/C
	VlegIPrlSTEw0AoG23TQ+rJ/xtIh8xTCCI99V0cAAjVlI/j2CWIVeDJYIwVZGu//VKDQZO2uEBg
	bix
X-Received: by 2002:a05:6871:e80a:b0:48f:e0f6:c467 with SMTP id 586e51a60fabf-5126f6ba035mr1787603fac.53.1797720134555;
        Sat, 19 Dec 2026 14:42:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:54 -0700
Subject: [PATCH v5 23/25] clk: Keep notifier chains on the clock they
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-23-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
index 97e77c2ad388..6df360d99436 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -42,7 +42,6 @@ static DEFINE_HASHTABLE(clk_hashtable, CLK_HASH_BITS);
 
 static HLIST_HEAD(clk_root_list);
 static HLIST_HEAD(clk_orphan_list);
-static LIST_HEAD(clk_notifier_list);
 
 /* List of registered clks that use runtime PM */
 static HLIST_HEAD(clk_rpm_list);
@@ -88,6 +87,7 @@ struct clk_notifier_change {
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
+ * @notifier_count:    Number of notifiers registered for this clk.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
@@ -110,15 +110,15 @@ struct clk_notifier_change {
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
@@ -138,6 +138,7 @@ struct clk_core {
 	struct clk_parent_map	*parents;
 	u8			num_parents;
 	u8			new_parent_index;
+	unsigned int		notifier_count;
 	unsigned long		rate;
 	unsigned long		req_rate;
 	unsigned long		new_rate;
@@ -154,17 +155,17 @@ struct clk_core {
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
@@ -1993,19 +1994,16 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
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
@@ -4739,6 +4737,7 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 		goto fail_parents;
 
 	INIT_HLIST_HEAD(&core->clks);
+	INIT_HLIST_HEAD(&core->notifiers);
 
 	/*
 	 * Don't call clk_hw_create_clk() here because it would systematically
@@ -5185,7 +5184,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	clk_prepare_lock();
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5206,7 +5205,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5241,7 +5240,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5250,7 +5249,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 			/* XXX the notifier code should handle this better */
 			if (!cn->notifier_head.head) {
 				srcu_cleanup_notifier_head(&cn->notifier_head);
-				list_del(&cn->node);
+				hlist_del(&cn->node);
 				kfree(cn);
 			}
 			break;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index 8f62204a5a58..b14cab1d9997 100644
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


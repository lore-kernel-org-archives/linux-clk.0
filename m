Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506123;
	b=G5OoiVSIF8bF/CE7+xbBn2Hf4bi0hcOEy0gBMkY/8QDU4mPkOuoZKs6Ro5tAVdSii24W
	 QzELeG+a5O83ERPYW44goNCZVT1yUfzcv1NDHq5EU1azEp2Ev4pfnGQGCir/gw2Z5kzMb
	 QihGsJVrgupz4Yf9KIR31yNXXwUlots2MFYqRAIX2GAOdZFzs1/2odgVhihgOLmi/RgPP
	 hPgA1v7oPIdkCxfLLSNXh+WTBfU7UDcxWgemvxKgUe0Cs5zvn3bnIgqQaz3xrSrtRd8Ix
	 FOciVp1kXrs/86uxNr5D+0e6Xf7aWw3sdkD4KdY5FDdSQazkfqlVdJgnZkyaSs76MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=GxFSseSRLNaT7JAy/XP/gq+vXJYNdD+U8DCzqoNJarg=;
	b=FCfA9GDACpopyF36nbovoU1ethENG7Nj3S6UcHGVmY8c87FmFUhXTckagvyJdxzHtszx
	 WoeVaET4BVUEQNY6dtcuLVV22XT0cmIzYx98hmmreWsNEPazprI1M5wvNAK+NMOsJ+9o1
	 JbgqGadAq1sETDSpow1e3TcYQRuu79JZn0+L2AwBts7zFg9/WGCxrtVaz6g2jAOygEQtV
	 ndyH4xN1v8QK9mQ+xtL7TLLJdW3/jjQzAkipZEWwOplvfSQFd4DPfFkGMhU6fKVUaaoim
	 PFne7qo1qLjDCtNOp4AFQ6V1JZJyM+v0LTOwGGN40cTVtTsoTZ+Cj7yL4/wk6LHrVAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnfOZg64;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC7260A262D
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC7260A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnfOZg64
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-720bbdbdbd2so1658351eaf.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506122; x=1799110922; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxFSseSRLNaT7JAy/XP/gq+vXJYNdD+U8DCzqoNJarg=;
        b=EnfOZg64Dxq+z5Vy8Ikay1cbumO+rnIJurAmv4XJRo+GJsUEBh2fEGN4PJl5hg++97
         WJbecEXswZ/0YWzyQ9v6KqbwCGucvlqlh1zHARs31qhA/kQwBIYPFHJCg5CnxRKc+TDq
         VabeIL2/S1xIPlNEaRgr4d6CUwfzZQqqaVi4YjijcBfrtIgOAvOvZiQ9JIo1hRFHyhI0
         gWibWzSxL9pJ8umJ5+sSqXVadVZh6zIXrgdESyFMEV/04UagpAo3hdrGqOsRVTyyL7AS
         T2p7FhmFzIna+UWQXdz1sBfIBaE5HQySIUqJ7LuDoa9T1PdQWySTUy8iw/dEXpJwcl/E
         uCfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506122; x=1799110922;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxFSseSRLNaT7JAy/XP/gq+vXJYNdD+U8DCzqoNJarg=;
        b=NSEI/k4Z2AB5xT9v2JACTHjIAl2Kc/2H3bEs/QxjqXhB/q/0A6tXS0NlWTaL+MNDQJ
         gCwDeFrzl+G4mCeBc9WJMbuv0Yqc92IWUMgPm3EIf08+fxgyNfn3hedVUTufwp4+Bmb9
         +yp2wTophCg8S/3kthx+i4W3eQbpOZQS3ZumR0gfW/Q5anQIru6BTDsvQwuB+11jxV9Z
         IoATzM+AcZZ2bhWcnIwOvztx+HvzYpEp+J0NMod7Y4JcAuJwn3FJEshEzwrA0/IMFPwq
         jnNFYzt0N6LNOllRupwewRHKuVDSB1kMNiiiJ3vegRPe71OMm1KPddj72UNre39V2KU8
         6fJQ==
X-Gm-Message-State: AB4q+uHwKFSguhmoiqv9BOJAm1aIRgcBDSviVFnYgyfXBcPyaOgpCtYG
	n1EJeJFGERRb0+X0CZIXdY6jRkEbB/EXodaBPt6Hsm3dECrPuCGuR/kP
X-Gm-Gg: AZFdTZd2CkystO24b0jgD4hHJJaWB6S4l7isYA3wV2GE+aYW4+Bs6zfc1EbHCno/5RK
	Tw8fEtB0qRbuzbyfuCUsBXw81myVpge8lQJqJMjYu5GvPG4oBX0qRjGj5FCUiMCfhXkgKGKezEg
	TGeQGN+y+RMlF2D4+MRggHdTqFgqAB/lVF00jWBeYUqIo7kExI49uWPdCSegHaGip3+Og0ljMal
	AfLsLEn4PzINDHLHelDWiO3BvcCs6zIsulAy47uz25hOjjqly9EEgPFTSaRHUhcq5KCt0P788BK
	L/YbpfzOUDj9zGOoG35RwzsnxskUjbuQaRHKr1RpVHvUi8DWCl3cDNgoh/RSRcxdeTunRWMfjlZ
	0J0V0knG0OFEWsakAnYaisdVF+q4eIoWQBlrOvJTy4yaotXrBTCKbvWRJjRubMMloFDSDDUESQd
	nTYih8qnIWezLmjzDc7DCepXCw3Z7zrq/3e8afNDGzhqtQOZQK1F1bpO8ibm9yKTA6HCwGKQoJh
	SQHMTGodODTl10cgJFNVNqawvl/y4UDHbQg2KXi9tvtoGZ9nragwJ+2cUyaNX2fnLCSsHuPQJjC
	BIK65pTiIxr7Z+b4IQP1fARRjo3ISvhIQ0ammCyx1MDky59Ix9NuaDk0NR2dGq+v6M1LTD0Dagf
	yKiE52pw4gzfp3fD2JO1Ygisy4eoHayKQ0McXECExWYC+iNM6mLjuxleihNhoC/gqNRYdkSDrDq
	DAtMWM4aiplzYUuxIjTu6nC1R7J68lSdmhGt1VDkD/MYxnpHV/ilUOhD3li2zjcp14P6lhD1btV
	17OUzd18a/U/h3boKj82bWkdUo=
X-Received: by 2002:a05:6820:2204:b0:6f9:91c9:4e5e with SMTP id 006d021491bc7-73ac61acc86mr16177510eaf.47.1798506122032;
        Mon, 28 Dec 2026 17:02:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:02:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:30 -0700
Subject: [PATCH v6 23/25] clk: Keep notifier chains on the clock they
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-23-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
without debugfs. The resulting structure is 240 bytes on arm64.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Russell King <linux@armlinux.org.uk>
---
 drivers/clk/clk.c   | 41 ++++++++++++++++++++---------------------
 include/linux/clk.h |  6 +++---
 2 files changed, 23 insertions(+), 24 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 7dee2e7c7711..71e9a20627d3 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -42,7 +42,6 @@ static DEFINE_HASHTABLE(clk_hashtable, CLK_HASH_BITS);
 
 static HLIST_HEAD(clk_root_list);
 static HLIST_HEAD(clk_orphan_list);
-static LIST_HEAD(clk_notifier_list);
 
 /* List of registered clks that use runtime PM */
 static HLIST_HEAD(clk_rpm_list);
@@ -87,6 +86,7 @@ struct clk_notifier_change {
  * @parent:            Pointer to the current parent in the clock tree.
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
+ * @notifier_count:    Number of notifiers registered for this clk.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
@@ -105,15 +105,15 @@ struct clk_notifier_change {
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
@@ -132,6 +132,7 @@ struct clk_core {
 	struct clk_core		*parent;
 	struct clk_parent_map	*parents;
 	u8			num_parents;
+	unsigned int		notifier_count;
 	unsigned long		rate;
 	unsigned long		req_rate;
 	struct clk_rate_change	*rate_change;
@@ -146,17 +147,17 @@ struct clk_core {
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
@@ -2011,19 +2012,16 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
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
@@ -4857,6 +4855,7 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 		goto fail_parents;
 
 	INIT_HLIST_HEAD(&core->clks);
+	INIT_HLIST_HEAD(&core->notifiers);
 
 	/*
 	 * Don't call clk_hw_create_clk() here because it would systematically
@@ -5330,7 +5329,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	clk_prepare_lock();
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5351,7 +5350,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5386,7 +5385,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5395,7 +5394,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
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


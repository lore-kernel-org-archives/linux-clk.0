Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678448;
	b=a06q0hQ+FzcouwcLDgdfCPCXVkjm7zuB4bsWUsfCyZhJJ9t75O4LhGqbvf/CZD5mcak5
	 HmStZjTuw0sBHVNBAjl3eTblCF5Jb4CvUhcdZM2FJWNLNK4XE1P9EXj5Pvs6HyP8vIqj3
	 7UIqCSTqTGvg9HJSTOdHWkwkbFLKr9owuubeDoP69I9+3d4600fpIdj7xZmdY0yGHCEXd
	 L+ECZaHKhWAq14HedHWtxuNUIHc6PaVpaZCEds4kUbcL3Xw2LSMECuUsag7mnRxLg0rfy
	 ti9V1kikNfZqbX4/26QykEiYmlom8C96M5HrTw4g1/Eulmr2OZXQfhtTiaRlnNPu9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
	b=GCnehD1VpUlDmU2X9YLRJnAcDvgYNc9Yl1UvPfSe9cEKwQwGA7ZaxpCIC1ZUAj4TS0jL
	 ZD188ru99fbyN4PhKdZGZMe/bFNykTI7/7uJ0Z4tfv7kPCvxmrymiSXai7b52oZGxP5oS
	 Q1YwY7uddzd8W6FZoiPRqH9GAxopZqPRp1knFsy826ZfHitRnTRLpdmGc8NUML1QE3iac
	 wd9Uh3Xt4i2v46IoqWPY91wCXrVcNRQKCrtm5t2Hwmgm7cOcjlz4xxhO8pBP/8d7HCsLR
	 GEygGiUrzP8n/t1tEjD0nBcPo278SSjaLJV5a3agri2fbJ7OQQIrbjSSGuTgA14mxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jB7ll0si;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A9A606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jB7ll0si
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86652a70a63so5071281a34.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678447; x=1799283247; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
        b=jB7ll0sikwnxqNWFWzDx2SNhsygF1KBj7QSb6J1qdrYebWKz+nthTK6PAN5hSpR44r
         /rzRK8nHqY2H30edLqkK57d7t9oX4pE9GkONWt1sQv+v0DTSXPm/yKogP4rz7XhUuQdQ
         fEwj4RUFADA/oLN+VnEAKUcRI6AEdukMN1HL3MNbgOlXk0mmSWtwenbJYrJQNf7jG+fY
         RFJM1GpbFRVS5coab9ntwvV1OqB3FfhXcQnTdpDOwou6VTu73/fab0uMehMThQlHwkuu
         br62+iko4JL96Hc4iL5nwR08YgdOvSYAO7409l96ZzbHh/DQw99P01vsNCPiTu/PQvNw
         rNoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678447; x=1799283247;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
        b=lN7InP/9QCNr7FvkE8xbwsXpXH9swsKxBypEiP8lzY8OReCMzxdckJE9VPwfg4crX6
         YsHWG+iaLTfOAB6SduwXnAI67gzXj6y3TvFkqnFPEuKiqbugCwF7T3UjqOnz3HWWALSJ
         s9DQvFsG+YIDU66uDbCxqgnaKbVS3cv9tT3mMvwFDuMbJn+KQA9Lxg0mCxCF0m2iPDM+
         iqQAKiNzkcsqeOLm9LoYTZhGt2DmgLoQFKlse/fJ7m3ORQOiRGuUYUZkEdBElSg7SbWa
         wlCaCSAMjR9naarSb6ZKF47dph2jkcaeZI5sIqGI5f4y3HVexcKU1TEgi5rmT0MUi10t
         rpqQ==
X-Gm-Message-State: AB4q+uHvvD2Ah/8yM3DbspwiDOrIskuzNgjKxM77rdIDyHRkp4w7M5VW
	ObOu6dhM+JeeHCA6F8IemgOjeG2tDlKvXOCgIYC8S7fSjua5m0X5263/
X-Gm-Gg: AZFdTZd4FHWAWpUp5HUmlel6CxYO6hEfUcxHV09Lv9HmAOihOrOf7ThRHP3ZTqop4rA
	996Wj2oPYUMYTIWxetGXTR9jFYWWlTreJapDDUHJxDturEqDE6wdDDFT2j6cb64mWGRkwgoAGgG
	Vch4vBxcwXp4AZW8mnEVWBY9SLjgIQdXr2Vot6ddJDfJ7b/Migr7YI20WFm/pzEDMZqrJGMNbuV
	vzYT2AB3Xq+biNNJ1W+sRk3n17p3m8H54mZyHrvQqJrvw4mk3SesRkGZY967zLyyQW8x3A4VJpV
	mBox8syIdlLJYKF39V27wI8pgarFUC6CW5zR32hbTLWFHLGwnRbvDjEeIjPEarUuIm8uaGg1MHb
	iqbHj5raTSkS6FoNkeZzncyD6J7hBKRgBQ+IrUBO3NBZjLQ2PANpiamWMjGm1KXHN8o71wG93S6
	HAsno84A7hIJCmrt3JMUpjEHNo8a3Jet3ugWRsFq2/SmNXA2FeJYtz9fMpX7ZrELHhW/r/0JX+E
	j53HHYLZh3hCLDB/usbWyFLJhc5LhJ1jVXjreYmlqwxTXbfbd9hxtVg4uineaSApBkEVEfYh6bc
	quTYv7iek/xdVkCKFM3bDP2VkL76UuZgjJwgRI97eyMU2rgKY5fQz6bCIC/j9VLOfk2TGQpbedl
	OGau5NPQjhmHhMUPKo9ki+8JCxk69Z4MZzsWSSa75HAjAfkNuubitaJFt/ghzRbzaK9nDZW+jm9
	uSKEZ6Ge4DRpQZwSxOZBDsCe9BJF0xutw1Jp+Ulzkb7ueU2vmdMlPKilt6iuPBh+70U+0Y+YKeA
	rWd
X-Received: by 2002:a05:6808:238a:b0:52b:7641:33a6 with SMTP id 5614622812f47-589a3ea2fd8mr25074721b6e.14.1798678447430;
        Wed, 30 Dec 2026 16:54:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:30 -0700
Subject: [PATCH v7 03/25] clk: let notifiers match completion to their
 preparation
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-3-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

A PRE notifier may veto before its peers have run, but ABORT starts
again at the head of the chain. A driver which has to save hardware
state or hold a lock across the change cannot infer from ABORT alone
whether it prepared. A per-driver boolean is also ambiguous: a
nested change may be aborted while the outer preparation is live.

Identify each synchronous clock change under the prepare lock. Let
interested callbacks reserve a zero-initialized guard after validation
and release it only on completion of that same change. Reject a second
reservation while its owner is on the active call stack, including
nested requests for identical rates. Give an unsolicited reparent POST
its own context. Document the previous and resulting rates passed to
POST. Notifier ordering and return values are unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Russell King <linux@armlinux.org.uk>
---
 drivers/clk/clk.c   | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/clk.h | 68 +++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 142 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..ad4b61691f8a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1878,6 +1878,72 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 }
 EXPORT_SYMBOL_GPL(clk_round_rate);
 
+/* The prepare lock serializes changes, but permits nesting by its owner. */
+struct clk_notifier_context {
+	const struct clk_notifier_context *parent;
+	u64 cookie;
+};
+
+static const struct clk_notifier_context *clk_active_change;
+static u64 clk_change_cookie;
+
+static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
+{
+	lockdep_assert_held(&prepare_lock);
+	ctx->parent = clk_active_change;
+	ctx->cookie = ++clk_change_cookie;
+	if (!ctx->cookie)
+		ctx->cookie = ++clk_change_cookie;
+	clk_active_change = ctx;
+}
+
+static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
+{
+	clk_active_change = ctx->parent;
+}
+
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data)
+	__must_hold(&prepare_lock)
+{
+	const struct clk_notifier_context *ctx;
+
+	lockdep_assert_held(&prepare_lock);
+	if (guard->cookie) {
+		for (ctx = data->context; ctx; ctx = ctx->parent)
+			if (ctx->cookie == guard->cookie)
+				return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
+
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data)
+	__must_hold(&prepare_lock)
+{
+	if (!data->context || clk_notifier_is_prepared(guard, data))
+		return false;
+
+	guard->cookie = data->context->cookie;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_prepare);
+
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data)
+	__must_hold(&prepare_lock)
+{
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie != data->context->cookie)
+		return false;
+
+	guard->cookie = 0;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_complete);
+
 /**
  * __clk_notify - call clk notifier chain
  * @core: clk that is changing rate
@@ -1901,6 +1967,7 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 
 	cnd.old_rate = old_rate;
 	cnd.new_rate = new_rate;
+	cnd.context = clk_active_change;
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
@@ -2575,6 +2642,7 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
+	struct clk_notifier_context ctx;
 	struct clk_core *top, *fail_clk;
 	unsigned long rate;
 	int ret;
@@ -2602,6 +2670,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return ret;
 
 	/* notify that we are about to change rates */
+	clk_notifier_begin_change(&ctx);
 	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
 	if (fail_clk) {
 		pr_debug("%s: failed to set %s rate\n", __func__,
@@ -2616,6 +2685,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	core->req_rate = req_rate;
 err:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -2920,9 +2990,14 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
 static void clk_core_reparent(struct clk_core *core,
 				  struct clk_core *new_parent)
 {
+	struct clk_notifier_context ctx;
+
 	clk_reparent(core, new_parent);
 	__clk_recalc_accuracies(core);
+	/* This standalone POST does not complete an enclosing PRE. */
+	clk_notifier_begin_change(&ctx);
 	__clk_recalc_rates(core, true, POST_RATE_CHANGE);
+	clk_notifier_end_change(&ctx);
 }
 
 void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
@@ -2956,6 +3031,7 @@ EXPORT_SYMBOL_GPL(clk_has_parent);
 static int clk_core_set_parent_nolock(struct clk_core *core,
 				      struct clk_core *parent)
 {
+	struct clk_notifier_context ctx;
 	int ret = 0;
 	int p_index = 0;
 	unsigned long p_rate = 0;
@@ -2995,6 +3071,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	/* propagate PRE_RATE_CHANGE notifications */
+	clk_notifier_begin_change(&ctx);
 	ret = __clk_speculate_rates(core, p_rate);
 
 	/* abort if a driver objects */
@@ -3013,6 +3090,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	}
 
 runtime_put:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..46cd175c8bfa 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -15,6 +15,7 @@
 
 struct device;
 struct clk;
+struct clk_notifier_context;
 struct device_node;
 struct of_phandle_args;
 
@@ -62,16 +63,22 @@ struct clk_notifier {
  * @clk: struct clk * being changed
  * @old_rate: previous rate of this clk
  * @new_rate: new rate of this clk
+ * @context: private to the clock framework
  *
- * For a pre-notifier, old_rate is the clk's rate before this rate
- * change, and new_rate is what the rate will be in the future.  For a
- * post-notifier, old_rate and new_rate are both set to the clk's
- * current rate (this was done to optimize the implementation).
+ * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
+ * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
+ * rate and @new_rate is the resulting rate.
  */
 struct clk_notifier_data {
 	struct clk		*clk;
 	unsigned long		old_rate;
 	unsigned long		new_rate;
+	const struct clk_notifier_context *context;
+};
+
+/* Zero-initialize one guard per notifier that holds state across a change. */
+struct clk_notifier_guard {
+	u64 cookie;
 };
 
 /**
@@ -91,6 +98,41 @@ struct clk_bulk_data {
 
 #ifdef CONFIG_COMMON_CLK
 
+/**
+ * clk_notifier_is_prepared - check for an outstanding preparation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Return: true if this notifier owns state for the current change or one
+ * of its enclosing changes. Only use the guard helpers from the callback.
+ */
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_prepare - reserve a notifier's state for this change
+ * @guard: the notifier's guard
+ * @data: PRE_RATE_CHANGE callback data
+ *
+ * Call after validation and before changing state.
+ *
+ * Return: true on success, false if a change is already being handled.
+ */
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_complete - release a matching PRE_RATE_CHANGE reservation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Call on POST or ABORT, or before vetoing a failed preparation.
+ *
+ * Return: true only for the change for which this notifier prepared.
+ */
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data);
+
 /**
  * clk_notifier_register - register a clock rate-change notifier callback
  * @clk: clock whose rate we are interested in
@@ -247,6 +289,24 @@ void clk_restore_context(void);
 
 #else /* !CONFIG_COMMON_CLK */
 
+static inline bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+					    const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+					const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_complete(struct clk_notifier_guard *guard,
+					 const struct clk_notifier_data *data)
+{
+	return false;
+}
+
 static inline int clk_notifier_register(struct clk *clk,
 					struct notifier_block *nb)
 {

-- 
2.53.0


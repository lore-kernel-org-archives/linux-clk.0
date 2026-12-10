Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899367;
	b=32MHlfmZ4sTcRWstToWXkiLBcYHMmx6cd1Ebtfek63fqtYqUZaFkT2dK38+HMBfQPYCQ
	 c0BVufvV14tscx7FcfizDPlq4LlrichVuVdBLkkN2t0pRLoI4AvX+1K7JPJPAxfUCQHYQ
	 Kw/UcGBJdntWewqJHJDM14xU1LV7N1FIQ1waUwDSIDAN8GYS2FRcflN/eUBRkGEUGQX/G
	 Ft7MOJAnVXo/SYyPBj9MY1Kr08fJ0ufFSHbp01l3BdE+mxwrVrxIFHX6PvWpytLJZ8vgT
	 eRTroOvNmkHc+5rKSXgVpP+5azALD9fiQibL+qRmVp/T/mn0InEmocc1T0zRUoG2nMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
	b=nThEMBoiXDOAt/lK+Z1BitBa8XyJHGI5gZJvmkXyjR5dT/aSxz4xW7NCo4HFxRTZf/Si
	 VsikRJz/74w7DdMr6Vz99X38PNq8b+zHp6REl7opu10crMJXQrybaPVaVSSOwryHBaReA
	 40HXyzVAJ9icf89ZcrxUxmA82IcbZb9zqyqd89ioh1UwakgkhpCHnr7bDYq71RO/n12l3
	 xNsabKePf8sj4J1hckDDKVzVuKjGFk2sLiIxZtNe9EsjrlCfmgODyWZrnQHS/tmG6w40U
	 H84OvBvBJEifXvsUH0XbYpABykYj/vV2pRZ7Vq3IjY0BcMdi4OOpybI+U2vY8n65Fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CripyPF9;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B847606A329
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B847606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CripyPF9
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6d68de53053so1483749eaf.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899365; x=1797504165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
        b=CripyPF93TIYV4FZbzsw4vleVRGOP+wfdomOSGZrQHCdIsNUjUGkogLpMgZk8fl/ZL
         3BWFVwQa1xmUYOmxCZdeY0LijdS/gddYd5+6wXCu1NRIM5XlJTFJHANAvCuzG1coXjtG
         VneX/GOG5bo4j3A6LvQyQ03i8jkD2D1QvjYF5h5mOi9zfGvkCkofAeDVcr0xmtnzAaRw
         8KK01pRDNc4xAbBGG8gZ5D9wWD/XPovWY7igyKJCiKHSFx+FkwEhHjscyc4+8EJhNgzo
         6sSqNlo29cRqQaiLFEmbJzTWMH7mAXPItR+0p6uHXVstnZfdZokLsnnOZnzE5ldafOxr
         fYfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899365; x=1797504165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
        b=T1DqpsiyJ/h3lVbvEExnOwYIlY8+/8rOnKvMItdzRpFnj1ql8JdSUc95ly/BY6JTun
         R5U7CfABx7Ry+AFnbag7w4w29fPLGWSWCQmOWPhvXK0dmM4+9QEvxYeLhotEgTRJdPDY
         /JitFkRz3lHu/vP65qF8s2ZRyfetUmiyXOzSdMlxOoFe2ZW6MnODse4HnlHw2eGf2b6w
         mOroPiKdf6Ylcw+61qWEdkP/Bwzabjke896bccU9N1Tg/4tTsYMpBl7YxrxmoF4xiEbs
         hH1d/eTA72nstv6o3vSKFNj7WZMhJT+n09yASfl3B2bAzwYzpkpeMMuyST0xXdH/fOCK
         h7Eg==
X-Forwarded-Encrypted: i=1; AL+hErFwlTN/1nBR4/EyivJnX6+nN/z4xixr2of6RoC7B1M5uDaX+afsGr5ksAUgPF0bHbrvnObPqzdYE48=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WJHHELALEpPWamowLtI4XQkWujnyCZDzVouh7+2bIb3J+SXSx
	W0oRJkaSVZnvtw3+mbLDUX/VIowJIjBbp56Lo/AQ/zwJEFuwb2+plW9U
X-Gm-Gg: AZFdTZfRG/0+UQyITqmHWSh47jTf1lE2ATzPmXknn1o6t8uFHg2IIvgaUQznnwvWaCY
	fP8NcrdQmzEllPLAtgrpqfS5huqr1pVtdteEDS1xyQc1pdng8+RUEzmuVmIzR2Na3PD1xtYER2Q
	abvnNm93Xa1JAcRowuqCYv3o5Re1Z6vaFLW0SzoUAmscbngl1kUB5MS0LbPWBG0cASYhv6V+ceU
	Z1N1EBROz7OI9nzTV/hP1N/j6ErwhfG1AVBwVKAyw0YoNW+f60tcai5HVP3PPeiFFbT8enNjfTv
	f1vsrqDu7NyKSVzToLZf87xKuyDms6qULQfnrKN16DxeCEEVvZ+dLIsL4kiY86e8uSE+lQ063Kh
	2vPmlqrpryw2uRoJCHOpC+4lDWAUQ+W/WW9VUXkods+trdx/LCfRNa8gCyOc837l1ihCuRMRjU/
	vnNIVDdu3aSj1Aqd9VJdWPl6a77nlECRte0cxrAm0lZqGmHqnJsAmMvlwrjgFzBpoG87+m0SBHz
	Uu2CHMxG33w/A/H/o73wnHwmACecpSaYiGA6WbrST4y8EIZ06DtT59N+uAtWyjIORUExw39tYsd
	veAEj3kmj4z6CYGql08mDjgZDpt5/lnwrjXDYuVfgl7trYAg+gA0FTHCtreaGBUKXwHl2sEAkeM
	d1BAykbFRiwjxsQELv+48O22HU3S3mrPNyL/gUn/JTHsCzKjhEagokz2IfLSwiw3DoIr3ljg4rx
	KsuTijaFgvURlvsxBY4ZzLNTKaEv4JXspxqvDdCYZm19gibKaX/qWHJOqZRwQhFI99exfZ+dNlf
	IhB
X-Received: by 2002:a05:6820:c74c:b0:71b:c012:423a with SMTP id 006d021491bc7-71c29cb3922mr3125650eaf.84.1796899365198;
        Thu, 10 Dec 2026 02:42:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm5171139eaf.0.2026.12.10.02.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:42:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:42:32 -0700
Subject: [PATCH v2 2/2] clk: tests: Add tests for vetoed parent changes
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
Message-Id: <20261210-submit-clk-parent-abort-v1-v2-2-5f2e80614941@gmail.com>
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Check that clk_set_parent() returns -EBUSY when a clock notifier vetoes
the new parent, and that the mux keeps its parent and rate. The mux
notifier must get ABORT_RATE_CHANGE with the rates of the cancelled
change, whether it vetoed the change itself or accepted it before
another notifier vetoed it. When the mux notifier vetoes, a notifier on
a child of the mux must get both PRE_RATE_CHANGE and
ABORT_RATE_CHANGE, with the same rates.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk_test.c | 165 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 165 insertions(+)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..3df29847f30a 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -2364,6 +2364,8 @@ struct clk_mux_notifier_ctx {
 	struct notifier_block clk_nb;
 	struct clk_mux_notifier_rate_change pre_rate_change;
 	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+	bool veto;
 };
 
 #define NOTIFIER_TIMEOUT_MS 100
@@ -2381,6 +2383,8 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		ctx->pre_rate_change.new_rate = clk_data->new_rate;
 		ctx->pre_rate_change.done = true;
 		wake_up_interruptible(&ctx->pre_rate_change.wq);
+		if (ctx->veto)
+			return NOTIFY_BAD;
 	}
 
 	if (action & POST_RATE_CHANGE) {
@@ -2390,6 +2394,13 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		wake_up_interruptible(&ctx->post_rate_change.wq);
 	}
 
+	if (action & ABORT_RATE_CHANGE) {
+		ctx->abort_rate_change.old_rate = clk_data->old_rate;
+		ctx->abort_rate_change.new_rate = clk_data->new_rate;
+		ctx->abort_rate_change.done = true;
+		wake_up_interruptible(&ctx->abort_rate_change.wq);
+	}
+
 	return 0;
 }
 
@@ -2406,6 +2417,7 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	ctx->clk_nb.notifier_call = clk_mux_notifier_callback;
 	init_waitqueue_head(&ctx->pre_rate_change.wq);
 	init_waitqueue_head(&ctx->post_rate_change.wq);
+	init_waitqueue_head(&ctx->abort_rate_change.wq);
 
 	ctx->mux_ctx.parents_ctx[0].hw.init = CLK_HW_INIT_NO_PARENT("parent-0",
 								    &clk_dummy_rate_ops,
@@ -2488,8 +2500,161 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Check that a vetoed parent change was cancelled: clk_set_parent()
+ * returned -EBUSY, the notifier was told about the proposed change and
+ * then that it was aborted, with the same rates, and the mux kept its
+ * parent and rate.
+ */
+static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+
+	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
+	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_TRUE(test, ctx->abort_rate_change.done);
+	KUNIT_EXPECT_EQ(test, ctx->abort_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->abort_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_FALSE(test, ctx->post_rate_change.done);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+}
+
+/*
+ * Test that if the notifier registered on a mux vetoes a parent change,
+ * the core aborts the change and tells the notifier.
+ */
+static void clk_mux_notifier_set_parent_veto_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk *new_parent;
+	int ret;
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	ctx->veto = true;
+	ret = clk_set_parent(ctx->clk, new_parent);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+}
+
+static int clk_mux_notifier_veto_callback(struct notifier_block *nb,
+					  unsigned long action, void *data)
+{
+	return action == PRE_RATE_CHANGE ? NOTIFY_BAD : NOTIFY_DONE;
+}
+
+/*
+ * Test that a notifier which accepted a parent change is told that the
+ * change was aborted when a notifier called after it vetoes the change.
+ */
+static void clk_mux_notifier_set_parent_veto_later_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct notifier_block veto_nb = {
+		.notifier_call = clk_mux_notifier_veto_callback,
+	};
+	struct clk *new_parent;
+	int ret;
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	/* Registered after the test notifier, so it is called after it. */
+	ret = clk_notifier_register(ctx->clk, &veto_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = clk_set_parent(ctx->clk, new_parent);
+	clk_notifier_unregister(ctx->clk, &veto_nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+}
+
+struct clk_mux_notifier_child_ctx {
+	struct clk_hw hw;
+	struct notifier_block nb;
+	struct clk_mux_notifier_rate_change pre_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+};
+
+static int clk_mux_notifier_child_callback(struct notifier_block *nb,
+					   unsigned long action, void *data)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(nb, struct clk_mux_notifier_child_ctx, nb);
+	struct clk_notifier_data *clk_data = data;
+	struct clk_mux_notifier_rate_change *change;
+
+	if (action == PRE_RATE_CHANGE)
+		change = &child->pre_rate_change;
+	else if (action == ABORT_RATE_CHANGE)
+		change = &child->abort_rate_change;
+	else
+		return NOTIFY_DONE;
+
+	change->old_rate = clk_data->old_rate;
+	change->new_rate = clk_data->new_rate;
+	change->done = true;
+
+	return NOTIFY_OK;
+}
+
+/*
+ * Test that when the notifier on a mux vetoes a parent change, a notifier
+ * on a child of the mux is told about the change and then that it was
+ * aborted, with the same rates.
+ */
+static void clk_mux_notifier_set_parent_veto_child_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier_child_ctx *child;
+	struct clk *child_clk, *new_parent;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
+					&empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	child_clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	child->nb.notifier_call = clk_mux_notifier_child_callback;
+	ret = clk_notifier_register(child_clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ctx->veto = true;
+	ret = clk_set_parent(ctx->clk, new_parent);
+	clk_notifier_unregister(child_clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+
+	KUNIT_EXPECT_TRUE(test, child->pre_rate_change.done);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_TRUE(test, child->abort_rate_change.done);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_later_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_child_test),
 	{}
 };
 

-- 
2.53.0


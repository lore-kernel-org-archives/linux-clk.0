Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214661;
	b=R7L54bzwpRQl3se1ZvTBb7ek+Nrwf0+B9YGbextw96uwpnyazahIQHICkYLCYuC4/IEX
	 lMrrROwcsrKICpKlaacLAy57Ayw0jwFKRa/C3ME5GqwA5E+VBX9pg2d9Fh8QCWzi3H8ZH
	 6ZUsniD8z7hVbjswl8Kc3gjvTzFnkuz7QdqbYYmWk/TN0M2wYv07psNIDk68rjbOE9w7n
	 VGOlDj0ZKUAgitK5eE6EHom8kPjK7loUtCqyitP135SXSrUnLcUju0KzRavb/3Tgsq8yZ
	 EPFNoD3tHRvXlRugY7pLgR6QnLw73gBkVMaHnq5A7s7yjXCA18DwANV07m9TCsQM8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
	b=n8kDzLwd3M3aOzAK67UJgv1QCBU2qr96jwequ54cNqvw/CkYDpyieqrj9b7Dk2aWW2VB
	 oZU+nfZk0dH1l6LhPoVLNhNMGlHBQqrUbdpujz4GHQOrPDRKqMIbaemRWlRdCdHg9uFeG
	 NNRQR0tdqXFdMYiUrY8TyRcRYOaJALWAV/mi9dQj1W3UzPipEiBOIdulzybf0oYqNUKzP
	 VvDbRb7pab7Fg7mQFJu59U2Cr6EDMBaQ+mbtB/ZEDQlJ2QQo7YolzxbFmLAxrEu2Wdvf7
	 VNptVahXs2e2qDQz7JjzFK9SE4OW64Gkw8kruzdBa5KmdOSyswLK/vwskxD0dt/kyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQmp75wc;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8D7606A680
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8D7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQmp75wc
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-499f20c7054so1418628fac.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214660; x=1797819460; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=zQmp75wcrz7p4rDDFc4xBERBxlUWqjOc//lnd86RVdhsYmbpMlqNQjsDthiTeMe1VC
         xdW6AtD71QIffCrADMcP+K9gPU+j7VGGuz+/fDGj1i+ThNWPY4XN+ejxxkMUqtJEPG7I
         d1tE8Zx5OKF8CCQFZPbaj5hydgE7ma3zLmoRIoJSsS/uoY12xsdpSFZ4CR8wEylSBzVT
         KTNPuSQ4a7cti0HCnfCk9UAQmdO3xuSHXvOm+tQbYCJ0TRZL04wMEX/msEj6aij8tV93
         4bTF5+cPYBfsqq9Ii5OHJbaMGcqvY/Ktwj5S2/PZ1CN5lM+YWZsAXkkJNHh7H4vNNX7I
         lntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214660; x=1797819460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=nrsnykVb/msC8gSCxiAJokVgU3zTl6nO3QTYPuM8w+96Dfe9DfBCv7q2Le34wIdjEe
         QjWqGi2BkVjg2fGqFF1ozJCjJ/gjIJucQyGcPOzvkK0vTQYRXdB3wxpW42Cc7I0NKI1b
         ZeAL2eTAu3+rRX1G73UGG2qg4Labau9obfZSk3LC/UdCwMNyuM2xpHit2hAvcHettWyi
         cS06FuQTLKeh5vJFFtFGmO9cSKSAuWtb5LoxF+xyCUwbu0aGsZwsGWd/Zckulw/Wlqjh
         Vw/aPOS6m1eHyCwTtj1T7v+Fo5RRsiOmDCjGA6b7wB+V4FNfA565K2Luk9w7Q6o33vZU
         mbAA==
X-Gm-Message-State: AB4q+uGjbyBDLHAVTygUVM9NpgI93T33hiQ+VQZDumdyRboVivkW1mPb
	nIavU+dvv1aokgqS7AFML630/XJcfpiIykCc+W1ihGsaUT9LKoactMK5
X-Gm-Gg: AZFdTZfFovg5/fpwmKSc75V43YleBs0zLVASmT4N3YDWeB+lsKC+cW7LaD6zsUu02tH
	417o7b+JE9O+++zjua2Rf8nm3OzELA4h61YG+7K85svUjIv9w5ATqsqaE4D67Dh8Ye2acR8k7tw
	okay1yA3BTeitI/BHqLk2RzwtTl/qVETW/MBbJ1Z+/IlfmrfYyeYuaL9JzlQ95iCi4E0U4dJ3Jw
	sHMdY8lg+wKkxw92ZtmLuzZecg67DsxmixtaZUU/51sxz0HCbIizf/Hhe33XTcqMsO0vMhBQK4V
	dEL+FNlwgyfxSu2pfqv42dV6w2TO457iPieDFoXsWRervN01nPqZYvyf53Owli/AuOlogpPkLhZ
	BV53/djV2ONSKF/pd2oVeEG5SviQAFn32bd73ZH1EqiHiAtHPL3/kDHb4VPeRqvNo2XU1wqPf4N
	lnt4vhxhmnk18nzsSGsCX4t/benyaS7Voc7z54zBYSdFz/wypHBcyNw40E8+9hNKXeLeuUC+eEz
	QzSGa/o9AftKggO9n5r4Istgv+4+uC503SfmMmURMB0xL1+qIvTWVuY74eCugBFpXZEAeki4PSC
	1AyueG6FhHGfKgCuDuPQ525Oq2R2lQruE8pFO7IH5f1oKHjNE6AOBcSFUrmeZpx4RrSlexbuqQ6
	BE+WhWthXlsmTcLWgz4EckdItcQpu3oISkvUvtrOuQOXteSg9zirrJW3CD0ksZs0EKIBOB9owa+
	/AI0J+2wtxTDAE0S/yMuocMzgyjibUm7a1jnhxnT025FFPS0wujW7kSwCi89mhqCT7LwZzMwggU
	8A=
X-Received: by 2002:a05:6870:2f14:b0:49e:45d7:f3c with SMTP id 586e51a60fabf-4fef44cd8f7mr4700537fac.28.1797214660040;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:09 -0700
Subject: [PATCH v3 10/19] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-10-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0


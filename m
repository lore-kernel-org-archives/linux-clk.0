Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506108;
	b=tpJ2rxIwILIzVv3o0mv5b3N4WhMH6+I0a2NUMvMl/7P6Y1VCHS2vw5UXHdI8StCwwk/z
	 /8t5VWrYzDUt4csZFNlOg7nWUJj0xGtHtujBaIYvEQPY4vbPpAmL3/pkE8GsYvN2JC7fE
	 iGfCrBs2bMS9xwK1QiN70WuFo+49lU5jbUxzVjyimSq4nKofFzlUFuOQi4n3sFNNUVwQm
	 EEqnHoRM9/KfZRjFaFupENJgxuVOhjrlKJWj+w6TL7QmPsKWwXivD6rdW5yLd5t6o/E8r
	 U68ZqE4udUF8DEUThDx5fzc2i6uqAqhFxkgkFiHA+e9ZkjEPP16r8o9o2nDWudrvaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
	b=LP0SjKepo019YFlEs0uRzjQbYbXMzpVX1sClPtXlEn+1eZg3NqY13uqtJhULzf4qQskp
	 D1bDHQR2bN48+iqjWde44zjXrjxCYg2oF+mOepaEZ+uQgKIemjEdfgumFMnHBW2K+Zj0V
	 DTSnH44Qu1tVyXCqWCnt7aMFKx8/QTauOIqPhZQo/L5eQhq5IP8NnZVhn5sFkn68p6ao8
	 1wg1FPJVu8swrzPLxAI8WZOXnH9bKnxnuY5U125WUz91Wghn5T5ELNNXTsEW57qpAMFSI
	 0Oc4cEQHs4EopQNWGehP3ImBKJY0XgERzE5dtoXVPwwixCD+pRElshEudqGXOnwYwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuTdwR+;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDAA60A2612
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDAA60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMuTdwR+
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71e022635e7so2914280eaf.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506107; x=1799110907; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=mMuTdwR+R8owv5ZqSvEX0mpDOeaOpqNtp7C6d00YGAjlr5iSesawXzKOlAGN0TXZo7
         KGY/DpMxZ2O6rqbqsKxNIK4kmcAZI2MlXW+rD3MIhL5GorZ+MhItXplRLLjlYeGzEqFF
         hilWqe7rTpk5UD8pL46nqRuQJScm/pJDTOBnbVpRhTsBdODDtAU8RfOsCGB63FofKR3O
         x0TqJd0TUMHEph06MkkQF8Gt251vWAInE+D0clYU8nmrBX5zzasP7oH4pufo8pkuI9aP
         CNazZC5+rm9L4hPNeb4s1vxtMiMelE9sWwOUPcfaghtnyRIGQACllFPj4CeZ4SbZFe8d
         7bnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506107; x=1799110907;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=imf4qumgxe8WMvI75/UatIMAPEXHEx+Ra6YO0jZjI+3xHoK9FYBWE7gwVv0aHjS0b+
         5iwirRuAnywWJNRNMdBJmOML9WpJgKCA+haHwKgTxpkwWcuWvsWoGpLL1NcmGRm7kj/9
         gLfxC8v/eraY0xFY0dtsBr5CBAqbBferSXBeZkVDw29jTArPyloGX7o00jpzbMRjgWP3
         ZS4fAWhyQ3apaAUvDoYE4xcfRqiKaL7OLYvggeRUOSGXKy7VaetKJTEEbr9np8DEdYpB
         nSUhtVzg8Ey4t/r7Pv7gYRNHoZ6FPlW5KZqvFEkRKt6HA85tWu4GochfLr+Q/5a+CE/x
         7zYA==
X-Gm-Message-State: AB4q+uFBLKxkFTjuRG1CxVPkDy0dKsc6cfVekqsy/SB+yI8tCBmVOh9/
	3bFtTrrTyhLEw5xrAwZ1Ky+SNOSE6nIeECZ4gmhpEoCqIqYC5FPEkSbC
X-Gm-Gg: AZFdTZdrG+IqTDw1XMf4pIm77o3n0W/F/nIySUPm06TQFqHB71rrMI9Opa1TU3i0ClE
	J6xX6uQHz/5FnlVpDmOTeheCxXlPjK8mdAol0Hnuc7u66Wbpy9xqJswABaGikRx1rfy5gMuKypT
	7Ql0s1sqIW8gWG1+UOkWZq49otT913CDDkkHWnDO5wAIMcOIL0/mJZfHnLrAJUQYM0Q85SRIrUK
	RgVcCsvi0fSnVCORqhLgVU8gzkAUzFkRb+QaZHajVWg/+RDEpRCYlFxdji8WPgmT1UanDNzVGZ9
	FffvKuF5CFPTHOytXbr6OAM/nDD/UGdUTPTtlcwDMQD6qrVEVQqpBsKMdfuphsYcsjg7k7K8SEw
	OCB3EKxCyXstQx6wlx8BsLQSpym+ENTUSl4M2eo0hJXa/24B8i64PWQZD2myMnpbc/KMt33Iwwi
	5XtBkJjXQp3N022N7zjp8kq9HorvlvGZvKhzEsTYVbNy1yG1B7zWUUKlFliw2xrGU4dQzLRDdj1
	vp4Jt49WFlk8Sd4qcszezEyta/4BO22Wy3NR0SDt0m6rFC3mC7hwZFdHdh2Oq+GhfIVXYkE85rn
	VFccX5jSIqlbpzmTMW5sf5xpZh0SUeyTnBMQZOonbZCZrDa47oGiZKGlly4d4x4g/NWiho54DIK
	uOKrXk1kSn0EUofcPN0lrfW2wFxtOV9PNaUUZ2vQod8oNw+/dRcfM1er4baUVKXMHu6meL1gvMH
	y14J117862QwX/KkXglFSkRsJ02lM1pfJ6lAW05yvPRx+x9Nh7Lw4+F65AhmwVVwOV0BOpPlYZg
	W+xpkKrpEcayCsv1S5vxAzGkg==
X-Received: by 2002:a05:6820:708c:10b0:733:8151:e925 with SMTP id 006d021491bc7-73ac45c5d0cmr11203093eaf.20.1798506106779;
        Mon, 28 Dec 2026 17:01:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:17 -0700
Subject: [PATCH v6 10/25] clk: mediatek: Restore the bypassed mux parent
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-10-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Release that
reservation if selecting bypass fails, so a later change can still
prepare. Ignore completions that do not own the reservation. Report
a failed restore without stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
---
 drivers/clk/mediatek/clk-mux.c | 25 +++++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..594863adb945 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,33 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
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
+		if (ret)
+			clk_notifier_complete(&mux_nb->guard, data);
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


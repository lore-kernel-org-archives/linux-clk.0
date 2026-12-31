Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678455;
	b=l9qMHqVGEN5mfhSE2NXOUU+k63pyItRRINNH0Qg1hEB8D0HUYS+yAn3B+1FzEUk1WS96
	 20WgRVYmXKAz05i2eDnA8e88aV89EOM06hLH31N8nEweSbM1yItBXkkJHwVU+RIfss8R5
	 aAVVk6CCFVNYSUOM438ce8PdSyoJkChGzqd6A8mIpcc4ACcXjCdfx7ICfk5H4/z03ln9+
	 VG8GBOaQTqct92knZAiW0k8M3MjNGe3xTklR/778siVD8ljcijr4hOMqqCxK3LT9eLCk+
	 l7/YFvQZr3WZhwmuC5E9H+Bg+jnsDL8ngxbLD2ux3KQLUzq8a1hYHk129iZDZRxod6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
	b=KDVvreP9y0p4rEW+pLZHPhWIVxxB4X6g1ptaOpdQycBp8E9KRKAVPLMS/sDhjuKAllGf
	 vjWIbMHwAy7dld/Hfiqd9ND8vana3/qw1vHDlC5zQ9bHnMscCslSd3QSUURagbXy5SECi
	 +6J2VzNoDlRiw1agQG3wjHI3RoS5DqQ7oQmUXjv450yJuwVT2zmzAJHbFw6mg/30eUpDH
	 LpoCawgzt+OQAoMIrZI1NMoHdUThymZh+T+nbCnCotwv4BbaPE8l+0VoCsDHbPBVIywef
	 z9NWlrg/7hXNWbQrjFnV89fJP32v0M9vaQq39aVNlTpahJY7cq3Ej3ccODD2MBYtI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwiOHGb9;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85095606A697
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85095606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwiOHGb9
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5876ee16bb9so3986930b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678454; x=1799283254; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=OwiOHGb9W0V9ikFPuNv2wY6UBOx1r5KWDh0fKcUqlmiNRH2XqYIENPS8C73teGCO4r
         mE7UvciOkuFNhRdsoeuABbbStfkTp+3Mikme6SDc+MafTncPEr2AmqJUJsaiKumsFZnu
         21iQnlOvFUY/6bLX4ZM2U1LGkZNfLDv/q7ymAXyEkXGB9i9qCPKDmRHQNgwfg3Don+N5
         8F2fsWOUQib+luGOZVSv5R3okD1gQB0txOWv300EASJrG+Nxft4e2668aunVsHQhmTUf
         0px20Tk2z1uZFcC/pN9xnE0udgJgvADzFbXdH9NudEBLNoaNcOj+NNwrhIDq1x/NKppb
         8B3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678454; x=1799283254;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=YOcMoo9n9ce6Js0+jD8enUIu+GtY3BUNbEVrGXTM39tn3iwcCUtActzEr9Bv84rdz6
         BbAGS1IdM/rha4HsQN1FMSJNGcXp/Wh8+FasCeMZxdhb4dAjoXa5fw82kBRhM7MMwAFc
         gqUQ67J/J6lR3gnR65mjlBpyoHOpo/DC36610ZoANdZUM5T7i4T5m3NLz4nIALtJ4u8r
         7s8rlVIu8OyMLTfC1N2R9KhjWMEKIVeG9K57zkpIVk7YbXKmJbD67TixkTRLRItGLRqA
         zwLw10dpN6uHa9Uh9ajTAqw2j/tHiMHpeatREH6/c16COXzU3xa/03PxOu1DYcJzALNz
         qfZw==
X-Gm-Message-State: AB4q+uEGgqw93XlZQcgfLUGLY3ejxAcWouKpWF6KUUz/LeHMznxG105d
	gFVTQxYTtPBGZ+wkw/NKPKexAaiqGw6W/2aDhnAovcQXBna4YDvLX4W+
X-Gm-Gg: AZFdTZeNytRuV2oO0JbJU54cOollIcYZw2FJ2AhmtBfJA7E+bbjPt/1CwQeVP85GQfb
	hph0JGJaCkU3uTzWLQzd6OSxsHyLyECZES6kK0wIN39vADjGq/8DUjbFRgyPCirIslhlbC0DOI6
	+sV3Hgg9BYDCsiK7wnl01e3BUY4PoySu8elmP1Ta4rsMjfpAEY+xp4VGe/xaZ75Uz1Mqpcc1jS9
	JLgAaxrd3QH3TCoTfPqaMskOBfxfyuhN9WUYJGSZP98NLR4ZsnaIba4tQBkjHqWDTif0EZkABZx
	lvXS6ALHSTqEl7scHmofSBSM57ATjC0AGIOpqvnqC5C6Hai/gX1ZgimhcCtU8u4SaLkFkftBOD+
	+MyqW5rEJ2CPVjM+Kx2VoPJg6rThSbDLY7WI208pps0LjRBMHyQpseuxZpXPgULpxkMAKLdfV1/
	T0EwYSWCasDzqi3wj8PxTsPKxj91SfP+I52WipGKyYxvVpklpTTIuAdMHyaN16OMiVx+ADx0jGj
	xJMUxsORIs6fbQTetRUUgrXIJMPzQm1SaQQz3lmddiIecF8TBYhHykNuXAiMJHb41pYV9cwcXcQ
	tMlpU4eR8vAxJxRWt7FllW5YpCK17b5vQ2SqaesT8ugOiwn4vRPubZkXtLd6G15CFzdtpmDbu0n
	mtvpSizdQLj0TdZE1eUZNEDwG14lF6v36ZBvoet/irgSYmtmVuPt2fNeh7OIZ8ei80oAvXwGgnx
	LeMHMX8V9uIQ27Eo52ATxK8XC5KYORWEgF3H0FAvEEChRHBA7zSEfu4mfZKzANSWJ3qvo5we+4W
	Lo=
X-Received: by 2002:a05:6808:191c:b0:4dc:1374:99ae with SMTP id 5614622812f47-589a4f94570mr22889674b6e.56.1798678454582;
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:37 -0700
Subject: [PATCH v7 10/25] clk: mediatek: Restore the bypassed mux parent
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-10-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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


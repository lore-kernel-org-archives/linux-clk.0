Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899363;
	b=LSutRuoF8qlT6CPC7KCsDGxfr5cWIJ0K8xe9Hat//zJNiDP+z0fPUiTOqTmHtw2wnBIA
	 8jQ7dDLgXu7gA+Y291Z1/BW1yPL5yftDdeB3k1uERUedv1PfZMIMDLxdEZl37FE7g3PmY
	 LXJoD+M7m1s/Ef1m5tcwullUcQ5cNtqVHjpNlsKsABeHn28480lKVLX88hFWRlkpQzryS
	 f+C2aU+dDxEkP0sRwdfXpiBAxfPinHnUsIny/pjH8+ohuVo8CqWKw6R/VsSFGpVRCzbA4
	 K/zhNm4/niHNnx9qGT+qrEHkrvvJDCfxlEr5V+xPElLiJJeLO+Bl/9nHVx1151BlVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N6X4YpxdZlNuPZ/DnMrDzqloR5CHMF9drHVYlIEt+LE=;
	b=WAbHyi8kfO/y8qWpYN2TXSOF/mQJuUcZWI2oPO+vJnvXsTTN8bCAfO0S477aafUVhxH2
	 xVs4L6Gv1w5cgUXB7sOqMO56zryfrv4XntQY/QIb+G0UrJIeM6ZKr7aVvzOaJL9gfJsMD
	 L36/l9dT17FJ9En0g6BXn1o1GnZzn4yVZEd9pQN0Nj84SKgJJpN09l3OykhVqhZLJdEMh
	 qHHZl1FSHxUOQ3Hyd/9E/2wWVjQ3VkYb8eV1YsGuMrJ6L0lsQF0A023vq1GRj5rxCNAXo
	 q/U2h1nAck0vv0fF519E7xIZ2p6rucihT5GXiXesfzI/SYJRxj/KnAYg5QblWAjO00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rd3rdihi;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B08606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 10:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rd3rdihi
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6b1afdf5196so757438eaf.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 02:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899362; x=1797504162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N6X4YpxdZlNuPZ/DnMrDzqloR5CHMF9drHVYlIEt+LE=;
        b=rd3rdihiYNabMaonSwIPEtMQO/wMomYiKviFqpTSbbIoJ/3PWgf3tEcSigtcA+87RS
         9ahpMvNsHUfu0FvbTWDcTQ08VUzjGr5EkPnC7zILjxVc++LoBFLlYWT04QH1Ica1tGrO
         dhDXqZHYNq2LjLf9h604htT+dCyPplQUeuthJX+/LpOzuU8dEeAYewj4vwTwwHDd3DYB
         2JPcuLUaHOMdEnYa+s2Q0v8pgXFZ60SWasa0BpyuIm7MzxUJn/zd3X9v92ft/9/VgSMq
         m195kdbdBY4a7fM4rj9b2LvKLDLlvHNfhl/lgdZ3uX4ObZ5TR6W0HabongDe02aDR8/s
         j/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899362; x=1797504162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N6X4YpxdZlNuPZ/DnMrDzqloR5CHMF9drHVYlIEt+LE=;
        b=ObgGBii/k0+ctyVhTyyw7o+ABOP9stpnUBtV6teG1NfxZQUKeLN7Kf9fiWlh3A+KDz
         XvL2iSHMD4bn5vkeNuJcCMMLy/NVGEpcSee7IcMRv1JJ56QrTrLCEI5QBFHiOEvQUz6O
         zUp9qHkvOzLHz6agMoud5Cl+CxQfDn4azCFVSnvqmu+HXNxRqQ7PRgbyG0cFv4Z6s/XA
         vCNLMXGrAnU9lgcY1MOVf2mIbP4UJBTKF4+AT92gfM8M5JHkh2agR5+yL/H7WcG5oEO+
         L6+u+HK+zhoc3XT+6E08ZsABM1cGT6vTVQLsSZUFzox03IKo4aII4hzjB+RXs6qFeOwZ
         zzsg==
X-Forwarded-Encrypted: i=1; AL+hErEbhOXRxdjMd659i7pq/i7K2bVUW9/mncMidn8hEFNXmg4hN9ElkDaULbtFQDs0nMLQay2tJZ6I1jI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fowilPiVxgapObgyYNGOR9h+qYqwSPPsucSS/Qv2WTVHPt9QC
	l3CyQs0IIsCPQ8I5+fFxr6Tu6WthP3OCtggPvsSH1BsKK0i2DlD9i0fq
X-Gm-Gg: AZFdTZevX1YponwSL/+PNrnklmZToVcoKJC/u8qy1XmwJAMkj3jv1mJ/vnKSaFSplWR
	bm2zORly2y8WDChwUK6h3u0oYjlYgUTMbGmt3Ir8wPlNYagliaxvPOt9gYLjE9iHqix91sffB61
	IRMGdMA4Yhp/soKoe3VRq/JHnhSrWIgImcSD3GUHVL9q+2Eme1X7u2lrBc60MQ3isgmR5uVKjU3
	4EsNxJHaOJqFnxAOYGw79uHAT4IFgCGSiOAjVkQjuXNf/Nu78vLJt11ht4NOb/SIMzDlfIbpnlv
	+S8bgFp2hub1Ayil5vT+g0zedYSExaJ4smn3BGzFHAHNQzj2hg6sdf4jrjQ5sf8PiEoC64abLLq
	RoTdTloH4b6W8il1y88BzFW8hsgRdq6VonGuqKXzf/EqdZFySOeWzw0VSPBYw+czsxq8ReVn987
	8iMHMs79S8QdV/25X7LcpDhDC33qIO7oebLQv7xKa8jSd/4kretaN53PbwxWjKRtYBd7s6encHq
	apfWcXZV7vOfH/RZz711uyTJPi+RRbYuO8fhBY5gltTWe4FDSveTWqocXmbM46AGJp0xTBYGL/3
	2SGOmlEo15+VYYqkPdB3kWDeBsPMolFMd3mAsl5zDauhAoekUvQIKTtr2PaZVrOZtfwbcIm93s4
	BJlg8lt7W2tkOth+lkk16gDpCysdG9Wz/xJfVq13T33Px18apmKblmMprX+dnkHxNxtyZkPwJRU
	OPLyB61iJYnl+GbY9fj9HIm+601SiQBhFGCCjx5S96vkub81Dn9c8LILTPanV9EHFbG6A1t8e60
	xRp/5GJLr4XtZDGIt5WACcXmQ==
X-Received: by 2002:a05:6820:c60d:10b0:6ed:6157:4983 with SMTP id 006d021491bc7-71c2964d868mr2968984eaf.13.1796899361778;
        Thu, 10 Dec 2026 02:42:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm5171139eaf.0.2026.12.10.02.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:42:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:42:31 -0700
Subject: [PATCH v2 1/2] clk: send abort notifications when a parent change
 is vetoed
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
Message-Id: <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a PRE_RATE_CHANGE notifier rejects a new parent,
clk_core_set_parent_nolock() returns without sending
ABORT_RATE_CHANGE. Notifiers that accepted the change before the veto
are never told that it was cancelled, so their preparations stay in
place. For example, the Tegra PMC notifier keeps powergates_lock held,
and the xilinx_uartps notifier leaves the UART transmitter and receiver
disabled. The caller also receives the positive notifier return value
instead of a negative errno.

__clk_speculate_rates() also stops walking the subtree at the first
veto, so the notifiers it has not reached yet never see
PRE_RATE_CHANGE. Sending ABORT_RATE_CHANGE to the whole subtree would
reach them without a matching PRE_RATE_CHANGE.

Notify the whole subtree before checking for a veto, as
clk_core_set_rate_nolock() does for a rate change. After a veto, walk
the subtree again with ABORT_RATE_CHANGE and the same old and new
rates, then return -EBUSY. Every notifier told about the change can
then undo its preparations. No rate is recalculated, so the cached and
requested rates are left unchanged.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c | 38 ++++++++++++++++++++++----------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..4f9daffa4edc 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2264,18 +2264,23 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
  * __clk_speculate_rates - speculate all rates in the clk subtree
  * @core: first clk in the subtree
  * @parent_rate: the "future" rate of clk's parent
+ * @msg: PRE_RATE_CHANGE, or ABORT_RATE_CHANGE to cancel the change
  *
  * Walks the subtree of clks starting with @core, speculating rates as it
- * goes and firing off PRE_RATE_CHANGE notifications as necessary.
+ * goes and firing off @msg notifications as necessary.  The whole subtree is
+ * notified even if a notifier objects, so that every notifier told about the
+ * change can be told that it was aborted, with the same rates.
  *
  * Unlike __clk_recalc_rates, __clk_speculate_rates exists only for sending
- * pre-rate change notifications and returns early if no clks in the
- * subtree have subscribed to the notifications.  Note that if a clk does not
- * implement the .recalc_rate callback then it is assumed that the clock will
- * take on the rate of its parent.
+ * notifications about a proposed change and does not update any rates.  Note
+ * that if a clk does not implement the .recalc_rate callback then it is
+ * assumed that the clock will take on the rate of its parent.
+ *
+ * Return: a notifier return value with NOTIFY_STOP_MASK set if any notifier
+ * objected.
  */
 static int __clk_speculate_rates(struct clk_core *core,
-				 unsigned long parent_rate)
+				 unsigned long parent_rate, unsigned long msg)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
@@ -2287,21 +2292,19 @@ static int __clk_speculate_rates(struct clk_core *core,
 
 	/* abort rate change if a driver returns NOTIFY_BAD or NOTIFY_STOP */
 	if (core->notifier_count)
-		ret = __clk_notify(core, PRE_RATE_CHANGE, core->rate, new_rate);
+		ret = __clk_notify(core, msg, core->rate, new_rate);
 
-	if (ret & NOTIFY_STOP_MASK) {
+	if (ret & NOTIFY_STOP_MASK)
 		pr_debug("%s: clk notifier callback for clock %s aborted with error %d\n",
 				__func__, core->name, ret);
-		goto out;
-	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		ret = __clk_speculate_rates(child, new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			break;
+		int child_ret = __clk_speculate_rates(child, new_rate, msg);
+
+		if (child_ret & NOTIFY_STOP_MASK)
+			ret = child_ret;
 	}
 
-out:
 	return ret;
 }
 
@@ -2995,11 +2998,14 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	/* propagate PRE_RATE_CHANGE notifications */
-	ret = __clk_speculate_rates(core, p_rate);
+	ret = __clk_speculate_rates(core, p_rate, PRE_RATE_CHANGE);
 
 	/* abort if a driver objects */
-	if (ret & NOTIFY_STOP_MASK)
+	if (ret & NOTIFY_STOP_MASK) {
+		__clk_speculate_rates(core, p_rate, ABORT_RATE_CHANGE);
+		ret = -EBUSY;
 		goto runtime_put;
+	}
 
 	/* do the re-parent */
 	ret = __clk_set_parent(core, parent, p_index);

-- 
2.53.0


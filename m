Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678464;
	b=f2t8Q/tsmLXQua+inHmUqHioJ4ZdcihtV1Uqbrx8+W0mA1irH5jEFfesawgIXJXLjJvD
	 +zW/zK66LofhCahovDF2MWb3tn6MPNzDyRuJrGcNoBm+ad7gQjgBQlbIbFb7jONO5dxgy
	 lEcKGucGuG7BsjVn7CXWCzna4udPvVGrHCplzDLrS7y6zJCo+gkybC2pcxGng3FyI6Q91
	 MHrf/oPb1v1lAHyN6SdVMLng7bh+5W+uVfwlLwOEi6OV8eNRX5b7glc+SeY+DCIHJ8v4S
	 /IQujRdmDWVLT3XYr7rymsDWiQzpc9kgNNGAiu/SYDppQ99uM+RquVIlTqRD7mbXZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
	b=cUSptsqCxbbBBU4YoFEeEFOf75rnVF5VMrUHADTj8d3RpjrFqsAQ9rou/1eZIabpnbNj
	 w3I2HeKaFkP6TpbLTDvwO7mWblfT/C7iIe/xMfnIWzUWcTd6ACeD2JH17TbFp9GGE6IRt
	 Vpc3Pnikjc58ilHzd1BmHDRTT9FIZNXD2kUcNbf+5wipRRT4mckBwaGuaqIPzIUQzNEYz
	 YFn9GMK1C3kzw6tYRQOQsKT6aQnKIMS38KEuuuhs7SsK/GYA1B4sCE+QVhvx6so0n4Rww
	 n0mEb7Z3fZGmlIlE9wQA1BIli6HmF6eZfu/FhsTf+zrjOe5UEIpvtnWTsrnHOu6xWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbYKGBFm;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970BF606A6BB
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970BF606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbYKGBFm
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-5876ee16bb9so3986971b6e.3
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678463; x=1799283263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
        b=DbYKGBFmN7CLDgZpOuRdYGjU4NE2zRn8k6/zpfn3B0MK9KqKNUZwNrAQ+yczeZbrxG
         WN/LpWbELToeSFYB/T5Yh7tKD3/X+zi1aoe5dEgIlZSdFnfk1AzO7NJ3aEpgbgfWmbYN
         +CcttEPWR2NIUPI2TH4xJ09nuMs3ZHS0KOBdihSJOO8SXcMZamzyywhjaIMs0miTbCQf
         jWJFpXCrR7P/pb5UlNYAT5N2YWOrjxccvQc5zjLZpJs2TZJn82poypIDSbYOOxmaQTT+
         ZcPWAXUOatVr9sHj6XHxYjzve9RKouanuc5FBKfxlUdtv0vaJ+gxbc/2d3VCSjTfftd4
         mITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678463; x=1799283263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VRg3Xhe5HHcU/rvmYXL7rWXlaH3Xeo8dGkkCwTVdNU=;
        b=aW7F/HjeLy7xBb0LupWnJT/buup98wE1e1bRC9ko3FqrSKXKLs+XVBpaMHCknO5vig
         D9WlCtod67Xmo8FID6vmwd31OY2VpdGGJdLIUfXLNKLp0Fugm2r6Vh9CnoutPhIIPCC8
         +CtPD4JVxXkoAqKA1Jz3gs0NCLRvSjsA+r1n0Oc5hG7TMk/ykH9ofUZRy2Lcsbk8zFrK
         3Ra9aCv3WpzaTb/sRVfYoWBSh1LNnqbnG22EkFIB8A6pKwpd2AVqlY/Wo+xrJ+JkSkJo
         n9UwPA0emN7vmSAG5Qt73MFq2I0cwW4EZuZqVkrJg4hm9N97wG2TIoGIOaOOwi3q2Vif
         Hcog==
X-Gm-Message-State: AB4q+uHFSjLR55p1iA1oWj91m+EJYtNddv8cf7ED4Y1UE46TORsVZb+4
	uTe6TptzZlaeIhvuXp7ClV/gO7K6Ld+1zx5T+vmOkCT4rBUOp2uPTReL
X-Gm-Gg: AZFdTZetKxgsFCeQrWqZp0z55U8S44J9Hn6bCKp5PQO850xK+6zZymqbUJ0WpJQIczO
	2YsHrXYiDax0e/vpl7EgQH0eb8b8svtwsG2lT5B540GfdJeBgB+3SKzeMadIc2GxLTF9OS4GmXj
	VteDK3i/MovmrsvZ9Jy1h6arsyhgGDtMv/7gGMHenm9wuW2yRyaRsQIAgRRJ2uD6xShPDRcRto3
	le0BLWuurGhRn7yYG+bF1Rcy4fsAyKezyFJior/yHNG37Q5Exd/YR5R4ZHEGC5bwBxFWfSRHTv8
	qG4ipvfpruXTjQ3FwLREQfFpKMpi4Novy1LMPsPI/stP0L00nxzjKgs/gq8vjcJDyXKojjdu/RF
	69hxWSDytseJaG+4ht4ctxxvzLxKMHaMy3syyIsaRwX1ZOjfII8f50wQcDSOy5HS67uqb8XLLrJ
	YdUvwqY1lC+bbzSFDRVLRlaPQ8UhrhNbq4LY/vSbw8ZtuksueFT8kkK0A+EGO6huavDXAFET40O
	vdwo2N6K43WLx6FBneDneFik7Y/qCiE7hIYbTJExJXWIkUo3c06iPeTbfX6f30aQOiAlkI2wT6A
	Jt/YINg2TArEvnMAOPbJjMpSkyKCgVd7lXxqy+ze8Rzqa3DyGeMrwI0jjfeBf0zSWUs8x2ETLzG
	+kpjT6KR+tYLWr7gIB7KuPswT0d4PYPgsOyMtTTPTc+lXCNTdW4bxlAWno+jqWBHbeKPt80Qvet
	HeNAlTNtxaxc/g14p84fBvO6ZGZz7gdvLPIKpu4kdBOTtSsFTbfFBeRchQD8XiIp8ymEDGfkZ8T
	Sg=
X-Received: by 2002:a05:6808:17a4:b0:55c:8ed:4db8 with SMTP id 5614622812f47-589a4f9eb93mr26059337b6e.62.1798678463535;
        Wed, 30 Dec 2026 16:54:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:45 -0700
Subject: [PATCH v7 18/25] clk: Deliver completion notifications even after
 a callback error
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-18-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
X-Mailer: b4 0.17-dev

When one POST callback fails, later subscribers on that clock can
miss the notification and keep a lock held or a temporary divider
installed. For example, adf4377_freq_change() can return a stopping
result when reinitialization fails.

A callback can veto PRE, but the result of the change is already
decided by the time POST or ABORT runs. Deliver those events to all
callbacks on every handle, even if one returns a stopping result.

Completion remains synchronous under the clock prepare lock so that
all subscribers finish their cleanup before the change returns. This
can increase the lock hold time when a failing callback is followed
by slow hardware callbacks. For example, each ADF4377 reset poll has
a nominal 20 ms timeout, so several failing devices on one clock can
accumulate those waits. Skipping later completions would leave their
state out of sync with the clock; each callback must bound its own
waits.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
---
 drivers/clk/clk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index ad4b61691f8a..274bb76b76fc 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1954,9 +1954,10 @@ EXPORT_SYMBOL_GPL(clk_notifier_complete);
  * Triggers a notifier call chain on the clk rate-change notification
  * for 'clk'.  Passes a pointer to the struct clk and the previous
  * and current rates to the notifier callback.  Intended to be called by
- * internal clock code only.  Returns NOTIFY_DONE from the last driver
- * called if all went well, or NOTIFY_STOP or NOTIFY_BAD immediately if
- * a driver returns that.
+ * internal clock code only. Only PRE can be vetoed. On completion every
+ * callback must have the opportunity to release its preparation.
+ *
+ * Return: The last PRE result, or NOTIFY_DONE for completion events.
  */
 static int __clk_notify(struct clk_core *core, unsigned long msg,
 		unsigned long old_rate, unsigned long new_rate)
@@ -1972,6 +1973,11 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
 			cnd.clk = cn->clk;
+			if (msg != PRE_RATE_CHANGE) {
+				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+				continue;
+			}
+
 			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
 					&cnd);
 			if (ret & NOTIFY_STOP_MASK)

-- 
2.53.0


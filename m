Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214667;
	b=TqC173LXEw0eNoYzG7DUMEf8C616ss0gVtkTy+RwyVAL4ZdbJIoBi15I/rLgAQabM+6/
	 4YjPP/ek8SdB28c/ChxP0MjHfEh3+wPZGXYv1a339JZ/rlLU7hKR9Oz8GEUb1FIOWUwDq
	 62yNaYSDJ8vFdwoD6W62Wqee/QclGChnCducrbrRQIaCjLF+8xTvdW7OQSjUCsPU1uHqN
	 r0RRPvp8so5SNu2EM2JMlgHDMSMdNHh80PkevDt5u49S3QJfmuCUC5bb9y/5phxEvUEm+
	 40/3NPAwvhwYtVqFWFfXATLEYFnR8HZ9SrwFlZb0zmzSSbZMJY681Diu+NVrBHQQguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=UEuzj28jritO4/T6lBTRjQObBk/a2z8HzaSfHIwUqMt1bYU4HqQEvERkq/x8hqL96Y4L
	 j+8q/9yHbZmBkxEwy92thYhw+25dvZ8Tam65/CLuEvE+MzpPfia9OdarnQKs1MN/zjEzI
	 +1Uofr3HQ2qArNVOKLo+kFvAd6MjXxdVzg5RuBwo9ljnbR5xmkAeXTN1cA3vgDmPQ6bJr
	 sKlwvArT5Sz8l0JsUyUbm13YGKE8V7aZZrOCuiAi4sXnDRfZ13HRoGWx5CNcOL2862U0T
	 CqMyItL4Fybo4FYN7pfsW/RI4RFF5atmPMX/e8LxubgJnviYI/J34b1/T77lhxFUJSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/jvgzXF";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E1F60A6F74
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E1F60A6F74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/jvgzXF
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71c180e6d00so1297272eaf.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214666; x=1797819466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=w/jvgzXFF1CitEWpK56TCoTIqOHEZIp76BWlwyXxSA26xNWFDbJtwu87xISEdons+5
         vos4pBktO5bOK4mdrahOdbyQpePflLR0XwTRTKdtexIpG9gjcWiMbAYukLT5hC7e6l0O
         2zZ+qSfMXpX/gnGQ3yz9zApu5KGxdXXQFjvKLC1hO2DRgYNBx6sYCaRGjiTKpY2dTgvz
         ixnWfDzmVtk8nbet2dlBvh1D0VbnLWaj70j/S/xDOvqx1z/TydQbOc+Sbijeqi7vlhLB
         UsyZpH3d57o6U4qF55TDIWkd+yGWH+JOqbUq/m8sfzaU5XbffsHVvZTE43sxN/Bl6RF2
         94Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214666; x=1797819466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=ZP+IxB+mp+i9IZk9hiBd1ZlXSAH1ftkAxSySGJTX8H9Q1EbbexRxhfxlw5mvUyq0L8
         Po0BAk9vqwPT5O6TtSaPsV8OMm8ophJaaivJRC3jghdg36gphvB2zvIA7xxPKMtc/foq
         U7nPeNaWF5jTuI7XPT7O2aijjGKe21V3IHYt/C9IAD2qkM4jGxpnRz7Y9PiRkw9ws/eO
         wI96jwnaQpG8co7O9E07oZR7W1xDFFkE1dsy7bPe2TGoyVJNa+lJ7f5AqsHM1HXF8ZFc
         3SaJXY0qXQTqXJbifscAEzYFnWulk2TEulyH9y9ck10KoIsJgWAnJAeVW2VhRDRC9sf2
         U2HQ==
X-Gm-Message-State: APuU4Z8+iXVwuLq9HGJx1FAkgKUrQwyyRuxdqy0OsO9HzFu+Si1g5n3y
	zlagC8OZeThvJ4gUhl153t5DWGoNRWoZ7mFdp8Q8N823xUG6WgHLalEz
X-Gm-Gg: AZFdTZdaoFnNpujorTiX54ZETiG1/Dw0pmO2ymYT81PX4QWzSd5Cod74ewCC2qHKhYO
	Jga4twUTvb8hzvy+hY1425HgbturQKS0bkdLgUVk9S0rEtLMl1xsI2+1aFDDwAFIkCsL1+VSu0E
	pR1NB5+YHMQD87YGs8vetGPziGiB8EVJqVhfZk0M+IO81YWx1SMMuA3ttMHJSR+ORAs8rUivDpf
	koRMemwg8vyWaz3usygyizue6a1TOinz7dcJtXXY6d3HKxVVNCvSPDPKE+DIJySpDkIr4Y+fF1c
	ajqi/Zaf8GGj5C31M08K92xqFHQ4XrA/lLAFWx0IKKMqdBhCZpen9kXaXEQEOXy805t6QSv1icc
	ohV6px8pGsLb4UlD7hRASQG+FgteRAqjsN+5Qzfliw9yYKVpyX2XCtF0PXgWCneYb1b+brxi0Pa
	Bjd+EaaZTF0Erjk6eWmMZl5ZEpqBUydaBcRzNiygRI3YCfGUiisinh5ocRNHHKX4nCXlBcgTvoM
	wb42nM2Y53Qn8SREYP+ZTjY12fx8MCp63HizGAQ6JF07AGIDnkvCBubiViWZkivua66Ym3AUsA3
	p3Bt62nGthuW3bpkeeDgbav/ohM/K8KYBDUpYbBqwJtu/l0d+HyIKIKcunBwAlJUY3471CERmhw
	qV8aJ6v3UPVoHLU1Pb0ygQFXFX9fnAl9criAACsX1VaX0m9ERNzezW+TAYTKugo21fLtfStekGX
	bylG1IX3NAwvOo0y0tMPBzPmXMvu3e2mRT3gps3RG3sUBFE3CXLTiG9IgW+hbly4+IWQ5Rx2g6j
	YQ=
X-Received: by 2002:a05:6820:1c97:b0:71a:f0a6:e2d3 with SMTP id 006d021491bc7-71c5fc4278dmr5672920eaf.33.1797214665849;
        Sun, 13 Dec 2026 18:17:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:14 -0700
Subject: [PATCH v3 15/19] clk: Deliver completion notifications even after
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-15-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 305119655933..69872f2f9bf3 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1951,9 +1951,10 @@ EXPORT_SYMBOL_GPL(clk_notifier_complete);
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
@@ -1969,6 +1970,11 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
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


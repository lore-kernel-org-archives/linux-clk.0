Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383579;
	b=PiiDsn1T6gfl3WLA0UijbXadkAEztwh8M3KU4LBb3ZoC7v4Y6S53U0VCTho9UCO/jBjx
	 jyF3IjyhXEFq3O69cNb5320I/OanQqEhgdt9y3727T3SuZldiRwwpBjaof+xsT4MSycr1
	 ntiZXN1h8hzJ/uyWLT6aje2s22U8i196eGJLUZOrykKCbmrOOb4HRSx5MCstF1JKQSvQv
	 irncCU5EexmQNGLFb9xl3F+3saC23tAIcxTb2eo/4JmdMi6MKDylljr3goZunMnhBra0P
	 cIC8W8dqVSlRTb69DN95xLvXYmBhca3MqPQbdYfTfZfVVD1xSWtBV+klpVEh/w3KKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=DhnQyCdPcGGTHQRpwIr4ZCWkLLMXCReGKZUPrhh16T2hGkrKA6Y07/I4Fy26GhHPCpmp
	 ttMfFNFEocWMVkbnggdPNXrLMPeZ1mQ/bUR5kcPm0RxTYNduHuj4Kt1DVBTA9X5EqXqZj
	 dfHtDr3SsbCNPMduDB7HrHzyIcEgWyfqXdFz73A1ssYZNqX6ku+SaJPtvIljbh6DZkB6e
	 DfyOMuGquDV41qh6HwFndzk4Wb4slLeAHmDENGZIfMYOUMAm/K9ICr9nmSreafHABBv7T
	 5FrK57diHVaYDTCHtuEOtwdB6pSDO3/2SH+Y5lpcUyEVexfnjs3sC2rQXTiNAiIUfNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf1+xTgG;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36D6606A698
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36D6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf1+xTgG
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-475920b9ca2so509304fac.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383577; x=1797988377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=zf1+xTgGAisPOwMuxjMUwJErnaVeFzql4BpgCJh11uN12bQHCbKYXri2OwhGA4qInK
         98DMT3hiOoq7ZCc7QayaT5w1ZO0KD/ALd9iiPL89Gy85gFKGl/uXKFN0iVNel8esksvA
         u7h+fJVRktCtmcRlu+AHxBriEOvplJ32ABZw8G5In2UI/SLw2MXUaAGU+hqbXwWmNBf+
         CHFI2zq/wvbhHIwdg1Ofsfhx5c4VUpP0CIcVDrnKEhj4eUzQJ865n+lXa6OLrhjzWJxq
         Or78SxnmJZuWqHGLU1GNbEJs5oDS+kwbk0DJKviyyJnrEYS/iLgS8m593t1icypR4VcN
         e3uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383577; x=1797988377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=DAFI2Kf7WqqrO5pc4i+EEGeiCZkYYUvJhA8Pga4e2K4wJ2fH4Ro9mtsG3+fPcQUGTv
         hVcWcSmdNiMYX019pSPb9wVivGaj8ICUKP6jrPYQWc1c90T6sBfMvCz50gSIzV+1LfjN
         2H5wDJcZO8I1/Bn7McbKPsPH8YNwg6IlZByci8vGy9pU4lA/e49Ffqe7YARkpA76rE60
         vdCB0PvQL36UjGw+Wu7jT3FxSHX5pQoO0F9ocXIfoZpYI/RV9rtrBnzhSozH1oXaNMHN
         H9FzAX0OYT6YLdvJMtpOfw5TWQTunQjswBZ0OVEh6K++rPLDz86Km/dSTrs6/MLnuLgb
         WZHA==
X-Gm-Message-State: AB4q+uG7UNnmCXy5X2ysv2eiC6WlH1Q69zhZvMvct698Q/Rg07hbNkGq
	ePd5ns31TBd8fJQwsqkaOrm0r+x0OLzj0CE3ORPsBtyKrvsPAJSNZ0T3
X-Gm-Gg: AZFdTZe0CO6cD4XGRUxznYZ4LnX6GVUjOkK5Y7E4ckakm4eU4Mom8IWwr4nZeu0razg
	vTa7JQTGXkxYzGWh8h8hTuiiqIwrpnji37194ibC1OstVbSjA8PcFkypTKwHasq6m1YlLR2bwRc
	//hmEnkAJMU+jmHfSwoPeqE6iNLsc2Dr4Buvg8Yy7MXz9If4G93mRw1VINbaVK7x/RQkjtP5+E8
	wSTJ96aB/u2LMtABKjzMy1Vfb/N+eOFbaQqhJk1cv3iWiF5z/y+Pq29yqR304qlEqDrW0RCEC6r
	wcfIq8X5r+4buldafB2hhW0Pa2HjM0pXizR2DsRtNIf5qEd9502XKLR/BNJeeitAVmqHN5JHFK2
	XrUBu72P0wC6z/3mPpuD3n2o9blEckjAiHYXUtWv7V+hSB1gj8FTefdeJO/t+cs+XmVE5BydwXa
	9k8oFhJku9IH3HkxjMwqu0OAkvAozjjtDSRNTWkFMBLWudfvlCux+vMdMPww+7DM2B1eUeM90pd
	6rK73uhsaj5Cd9F8XEOw/U5z/xKALk90hQKZi3OehxNXa6Eq3e8wcm3Cwovz/T8ompEUIlGMl2r
	O0lFIb14UorIJtvHYRjk47Knqq0Sl+nIjPoDryX3CrkYIjHL1pdwgvgnPh5NryZbblZVaYqDHUI
	nFW6HJ5VcicTugCjOxtjzmNrTiKxCKgU+ptUUdoWN4jUZ8kC/PtKIavLQ8cFbu6Q7r8zcsxnZqm
	LE5wpqPrC+OS1vYRQn/5iMe3KDcVra6iTM+pwgL/PzOOiPsV0k0YfKGNv4RdqlB0M6Rv30PJIae
	dg=
X-Received: by 2002:a05:6871:154:b0:493:bd68:526b with SMTP id 586e51a60fabf-508c7009a3amr1669482fac.51.1797383577306;
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:27 -0700
Subject: [PATCH v4 16/20] clk: Deliver completion notifications even after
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-16-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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


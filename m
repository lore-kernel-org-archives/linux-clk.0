Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720130;
	b=jPELzuc6kEMUQO38bh/D6cZkaGQRCXPwXsAz2YqaFWs7gybVR6cURV2Blo/Z/+k6F1eg
	 /owqrX0dLd6TmtbSXLhakn7McqAHJmyTYfS1xU3dNRzahi6izJrVd2AHWWaN4nCIR03px
	 FXOO/WSjET97vbdZNej0d6G4sZYKFR7oiuCP7pAuMLB55wMdA95jESZ9UuNiM1x/V3kpX
	 C0mK8Y0xSdR1VmYPURe8wNj2GtUK+mRRoHnM2hlYM8oN4cd3RhdDXA4M78AdxjM9a/T0h
	 AsosfQSjLkTkZNwqnHVZfQOycT9Lztt7bT8FcHS82QwDxM0qLrhtQWVyPvmxN9TwCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=JWYjomP9HaQrcNwEHluQLTPu45dZSzTgWxFGBxZp3m8vo6waVTHWbaO/gXnE+YHJQ038
	 rGiohErzHfvlgUvP6/HfC8LEoUI/nma7DLZF2DEa92krVDYZwdZMzvhL1MCdu2frPILX4
	 XVO/CDbMLzI9psMjwtO3PZXQ0/D4Jboi1fLchDR2OdlfsxDZuGB9+SlrGqS7ggRO/r8Qn
	 y1VVibnk3Ap9qZLsoT1AJCLYu7Be7R9fNFbVtU6B13fpNbWmAvmB1RgdmpI1XuV0k8XZY
	 TowXfyPA3S9+V3wVy0YfSDlPaIEyQAcji6ETIRKzhNjJ8pHMgy16OyQwdsiC/6plLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwZvxDUu;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C28260A2618
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C28260A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KwZvxDUu
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-7309ee564feso286449eaf.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720128; x=1798324928; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=KwZvxDUur8CN0ucd49re5e8kV+y3yJNqAUyC+0Q+di2k1L6g3sggaoeOv7DRhFzcen
         mktRqoWG35Xub4khLvy4ckkb40AgHx3TwUKGGcr6e7uklCCeOk66hPQGDGJyC/Ebok5P
         JXBDFVQH0oOEqhXI7p9oDt4ga7ioO7zEsyJUY+gG2ss815AJk9Fr5O/BvH7ExfZ19cxW
         M6LCe2A3nNR9DM3Tm6/8K3QsSrftAcfuq2JdDi1OFyGMdqhe5SsmQkd0cG4jJVZl8PMt
         STbcvEy5KPlNrdIOf23DcwAGO54y75gDmnHblPrCXjLBjnBFW4vTjLLPsQ8088EUrEzL
         lXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720128; x=1798324928;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=IrVdA7gyqQYSUl5BY0YLZxon4dNI2kej4Wt0kCiv0yom15exkXMxyShjPqv3NcggV2
         bBlXA4V93pAKZz7jXRul68LU4GksdvgUKFuiKFSNnLHIh9366Xe6PemS0QFy9tH5hLPb
         oRFUL0pU/nEdp8s+5ry5NnPMzAMupfCqG2gP08FPrhAPzPfsKAEFfLQ2lPEZEwt3AGcv
         T6efv1blACCECegeNLB1/EFwFyKXb3VG4w4ZanDM3Jcod9aSBcDzFdkD9xtuOtPy7KXt
         zI3wDq+8PgxJ6aXQgNWGCwEI0L+nVsyBszxVMhQqjri/FvPMI03O6Nz3ijW+XzjVv7Ux
         uwVQ==
X-Gm-Message-State: AB4q+uHqXFI0ZaF+/C24GejGZUlhmgfakVVhNgf9v+JJ+GMr5bi3bq/x
	aRh3w8qF+fhJkkMe+Wp2hVoyUzgqcjQNnaIgjKGJyLbywqHAJKXdQuo1
X-Gm-Gg: AZFdTZfooIt92wrmdYQxKPnpts4aF1vD1HXaT4LV1K7/gjeI4WurE5RPc9KqTvBxy22
	b4O7gq1oRzTPz1L5tLXnA74c30ALNKvhpTqaxfE+fYn63D6Da8E+DuqqSjsvAf4nwBhRbO6thXx
	x4N3hPD1N/nXyON6I74u/hJaq+oJICpsGnLh5ddQroOBdVjKjQeJOQTawVe0TkPoFsifJ0LwPS3
	ejYBkmm8xPix676uVUYbVOSNZogxP7SkX8lES0Q3YQCsiDSGdq7PklI+IwBtAq5apIyRFIckDhN
	imNMVo1MWbv03MeG/9r9+3RWCYZc8poZzUmXlW03i8sE8/QgLO/bcS9CfyoJ2IXDls57LNXEj0n
	1Upw2q4pNthXNMazZcqGFPkS6BbFpnt6KzkE+oQ2wfsx+6DTyTISJMMlzTU88EvnsuWQBFNNzrc
	OqeHrdgRLOwstMbaFkn7fDMqSf6b3R8NAL/ulVwbKEsxC9I/zCFO1TG8X33n+6UArTradGejXki
	Aikvu2PdN633ea1AVhg/HW6DAfiecOh1/n48Wx2prb3oOGEgx/p/A9yU/WWcDfh8DZHCibJS8DP
	VQFUhygvUiTcjJl674OzhgQKTHxx1mQEscrkxNiS1h8WMKiEifq0yo6bgeM4Rf/HVdNhF6g3CrC
	P6PEc3G0zEo0e4tiek2djXLsEC9PHqxbmQVUqhDvYyAlMseUvbUslSHFr94GZzQnYx/gjD6j4KD
	JwrLjC9kY692U6i7i6IMAMjO4lvhzvNtBeKKZh4EaiWV4AOmgqhqZzu0fUlpDN8gLmJDjzaMUkP
	OU=
X-Received: by 2002:a05:6820:80e:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-72d0022028cmr2899344eaf.4.1797720128012;
        Sat, 19 Dec 2026 14:42:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:49 -0700
Subject: [PATCH v5 18/25] clk: Deliver completion notifications even after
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-18-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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


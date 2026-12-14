Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214666;
	b=c+5GlNL09VJ1mTT0lfrLVOjx40/VeYbtAGRj28QTHlmfgj06DCFUSNEXAHFTlfEVEno8
	 pqq7UTuMHVQ6vVmqF0E7a95T8tV1y5T3DlhYergGpo22u2MHQbk+6BA9oLNdhIEiajIwa
	 ttJoiM3V28rSzaqI73Wo0Sc3QJ/BobV76XjCs0r4NzQnIsix7WMxTCar5yLs44Rm3rjdb
	 BQ/KMIq+DaxyfDe6wENN9D/83/3jIX/GBagb+j6oTut04JVGYnrfQvcObcZ59oOSDJT/Y
	 NqIErDH+PcZmxs3N8VylzyQaal2yN3/DSZ5Hvy/SNoUlcEUMc0wFzIn5/tt/mc3wfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
	b=IHPWwxSEnW9jV8Lm3h5Mt1aJWP+OzNJz+LTgC6q8fELkaNDmIKdGfnODCZMlTdkSNEUK
	 VVgwhYfgTkV/q4iud/8Mz520DLUs06DnzMgKFEns5n+PYg2YE6g3Uky+nVp6Mgj8hb4nA
	 aEwFhetAQWQboHF36XNNvEavA6SUUVBIZGo10svUyI6NvsBuCrrC4bJWHILka9xu/wbLW
	 MOqplcyhM7gfV9izhlLEYB42nk+oKQMqLYCfVnecJTYyZTXU/1thcE/nCawftEYQ6WU8V
	 YTbzRjVoPHXK5sA65Fhv6S1wf7SrVjAuP0BB0Gic8oGLdtBUb1g5NSjQ9dNJNIZTwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+h0g89M;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE00E60A6F45
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 02:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE00E60A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+h0g89M
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4a77761ff8aso1864251fac.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 18:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214665; x=1797819465; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=N+h0g89MHPfEKdG+Y2Zl0WWy8PKyYhTAnYRelPlR+wgk00hatrohIlsTvr9YjkbspP
         gIM80iw+VbrAtkdN6WLJoyibwAMpu5kJkD+I/yo+ivDPEM/SUz0xTPnwpDIMulBdcSMc
         XycEx8SEVkVIuweZJ8rXqM+anzhzG7s5/rd1yPuUN7JmW01dO00Af0DPfI2zWmkbXA7g
         0OpaDxJa98/a3cWJBw593iZ4ukm9t+0nFQ/Qe+AeDZ2j36gvtISfy/WQmJKbGtx6bDcE
         wlpKbapEKElDR6jwadtKWK9Yxu9IIzrL0khGUovS+ALiWkroWJMJsPOejUyaVYSEokfx
         a58Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214665; x=1797819465;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=04IuoqJIUV/Ae4W9FAMITkK6BeEP9bJrX0S4g9GoumpWN09fvMYGcl6VadQ0+x6ql5
         j/G+6ztC2YICz4bYERVYPpcjGFnPcPST8IYpibWpqLtEn3bnZjF3wgt5rrk/lkOfgLI0
         uPr2mvQkfz8U/4kC/ZL13cSI13/7/vqiIaT0bffnbnICBkFBV33NrVVSwVQM5hgRJ1iA
         asVjpkqiXlR8ebShUmBNTOROyxOxXJ7CgG4oBGKYv1pEflZFuULtBJI61aGgpgZ3qHYw
         SdqokWWyx7YVQbx4446+d04bM51MgQQ1Fnt8CmMowIb9r55EgQZuBuIe9ANwo/6mGXLB
         zahw==
X-Gm-Message-State: AB4q+uEQfyKgrHbphtXtJXPGQAqGm7YcMXE17w8ZOhlYPVjYwMNLWDI3
	2DGPc8uy2SgiwauLS6jzAXsEhZUQDE3/7DupQNKM+pDqXqCkStO2M+au
X-Gm-Gg: AZFdTZfuogyZnfCgpMomeZzYW5CX0vRR0Ft8f/E2XT7TDte8KUMbeZMPqp1SMosbN+t
	IhdQv1/hzYFooTMW5RgXgoPatn/3tsNJJX9Uy/t2TdA0Kha56NhLgmPOB3T7kMwOd8HA/RR+ukR
	zJ+lkpoc7yOXjSP/6Q5iYPFoMsE2hiD+K4YQ8sitUaYSWijVC3OxkbGlzo0shdZlolT3z8haI3e
	zhXvmjV60fmJVn4/WSiC4ByoEBGBfLLGp9Oc4Qm22LxoZEuC2ta+ugaSGyUN85jMaJHJ7QlVmh+
	xKC9F9sIB0duORD3ZJktOx9idYk02gwdNoBCLEKsxmHYvCjcQwsjQTpvYhDJJC3ZsNNp0L/f8R1
	VtgTXMPRukbTTO0cIxlHVVZZC0tz2eykwzxV8ZcgnMn0Qp7cMp+ThtB7qwgSdy2hNvjp297hktx
	4wR5j1NXCm/HcZgCiYmRhPdm5YgbBj4eZw9ttI+QCMWmVYpKfIQh7pYFXbNwl739gYUL0LPkNnd
	DubC9xHl4OqmFRh6pEmKnxK3Piw+ioVnIAmUrmUe33yh+EHsWQlujCR9HWDrMH4YS3ATIRc4zyN
	1lS3k2eE4O385MPRPY1xKLxXryHJs9NtOFt6JvgyokpLXPN/WeJTOtpjmZEtqFgWgjaQUiLuX8r
	g/Imbi2YvjRTlQYZA0AW2C+bUKpSi3FGqQNxnXiYl0B0w9pK0rgab+DkNyDXHsEtLFbpV51oVEo
	oGy66VifarSWeUbLA2msqj/DznC03ELvJDW91e1VpjQ50jpM4VZo0Skh2TRjlu4w92Sajy2jaOJ
	uI=
X-Received: by 2002:a05:6871:8782:b0:475:e066:770e with SMTP id 586e51a60fabf-4fef21ca31amr4889118fac.21.1797214664896;
        Sun, 13 Dec 2026 18:17:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:13 -0700
Subject: [PATCH v3 14/19] notifier: Add an SRCU call for events that cannot
 be vetoed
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-14-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a clock notifier returns an error on completion, the SRCU walk
stops before later subscribers can release locks or restore their
hardware. Only the preparation phase of a clock change can be vetoed.

Add srcu_notifier_call_chain_all() for events where the caller must
ignore callback return values. Share the existing notifier traversal
so both forms use the same locking, callback checks and tracepoints.
Keep the stopping rule for all existing interfaces.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/notifier.h |  2 ++
 kernel/notifier.c        | 38 +++++++++++++++++++++++++++++++++-----
 2 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/include/linux/notifier.h b/include/linux/notifier.h
index 4eeae9741a6e..638bdba01bcb 100644
--- a/include/linux/notifier.h
+++ b/include/linux/notifier.h
@@ -181,6 +181,8 @@ extern int raw_notifier_call_chain(struct raw_notifier_head *nh,
 		unsigned long val, void *v);
 extern int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 		unsigned long val, void *v);
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v);
 
 extern int blocking_notifier_call_chain_robust(struct blocking_notifier_head *nh,
 		unsigned long val_up, unsigned long val_down, void *v);
diff --git a/kernel/notifier.c b/kernel/notifier.c
index 55fbd2be7407..f9a908116e2c 100644
--- a/kernel/notifier.c
+++ b/kernel/notifier.c
@@ -52,7 +52,7 @@ static int notifier_chain_unregister(struct notifier_block **nl,
 }
 
 /**
- * notifier_call_chain - Informs the registered notifiers about an event.
+ * __notifier_call_chain - Informs the registered notifiers about an event.
  *	@nl:		Pointer to head of the blocking notifier chain
  *	@val:		Value passed unmodified to notifier function
  *	@v:		Pointer passed unmodified to notifier function
@@ -60,12 +60,13 @@ static int notifier_chain_unregister(struct notifier_block **nl,
  *			value of this parameter is -1.
  *	@nr_calls:	Records the number of notifications sent. Don't care
  *			value of this field is NULL.
+ *	@stop_on_veto:	Stop the walk when a notifier sets NOTIFY_STOP_MASK.
  *	Return:		notifier_call_chain returns the value returned by the
  *			last notifier function called.
  */
-static int notifier_call_chain(struct notifier_block **nl,
-			       unsigned long val, void *v,
-			       int nr_to_call, int *nr_calls)
+static int __notifier_call_chain(struct notifier_block **nl,
+				 unsigned long val, void *v,
+				 int nr_to_call, int *nr_calls, bool stop_on_veto)
 {
 	int ret = NOTIFY_DONE;
 	struct notifier_block *nb, *next_nb;
@@ -88,13 +89,21 @@ static int notifier_call_chain(struct notifier_block **nl,
 		if (nr_calls)
 			(*nr_calls)++;
 
-		if (ret & NOTIFY_STOP_MASK)
+		if (stop_on_veto && (ret & NOTIFY_STOP_MASK))
 			break;
 		nb = next_nb;
 		nr_to_call--;
 	}
 	return ret;
 }
+NOKPROBE_SYMBOL(__notifier_call_chain);
+
+static int notifier_call_chain(struct notifier_block **nl,
+			       unsigned long val, void *v,
+			       int nr_to_call, int *nr_calls)
+{
+	return __notifier_call_chain(nl, val, v, nr_to_call, nr_calls, true);
+}
 NOKPROBE_SYMBOL(notifier_call_chain);
 
 /**
@@ -654,6 +663,25 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 }
 EXPORT_SYMBOL_GPL(srcu_notifier_call_chain);
 
+/**
+ * srcu_notifier_call_chain_all - Deliver an event to the entire SRCU chain
+ * @nh: notifier chain
+ * @val: event passed to each callback
+ * @v: data passed to each callback
+ *
+ * Use for completion events that cannot be vetoed. Ignore all return
+ * values, including NOTIFY_STOP_MASK, so every callback can clean up.
+ */
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v)
+{
+	int idx;
+
+	idx = srcu_read_lock(&nh->srcu);
+	__notifier_call_chain(&nh->head, val, v, -1, NULL, false);
+	srcu_read_unlock(&nh->srcu, idx);
+}
+
 /**
  *	srcu_init_notifier_head - Initialize an SRCU notifier head
  *	@nh: Pointer to head of the srcu notifier chain

-- 
2.53.0


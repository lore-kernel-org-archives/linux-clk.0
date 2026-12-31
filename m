Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678463;
	b=KhsnRukWg6Hg/RZqk3bCBvlcucgAcBhzpK8MTjL6kqVIF/Vd5NTvy17AHMOWvkEj1RJ8
	 mhcE7zAT5KjSqskAfhuTkHcyef3xzxewHbNRwb3U8XLBajgCHx+f5zh03THNPScY+Qd6K
	 fqnA4DPGVemQf7OYJCyMUDq9y1/fHoDQHLyRbHkDlOOHNRnUR1QhNihhmiq3dBxJRs0dk
	 g1VZ0gnJKtOq/tl+oJC5r3oshuaIxnyFoJTsf+8zp/64a+n70XxhkMETR8zH9JOg9vaPU
	 fqcS1zX7YuiXN4cHmF+5aS980VyMBjVJ7gTWQTheTZdIuazmuwNW9g09D5RgHGWq0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
	b=J/3wtGljq4cu8Z0QzJjMLcAT6kEAu5/Cxb07u75HiNyAXK5H02B5W6/v78Husk0rGd8t
	 xqq+BHqmpLUFZWce3rU8nZ761CeMM1F3/3+aX002rtBkNEwiR5YfCFtnxDOwD0/d1JfN0
	 Xfubx9G40K6tLuPFYlFzA474PvTbwRwaISbGbw0gm0D4G0Bbsf4J6Y+u9myIhyT5x3a6i
	 +tunNXWwduvE1kgWNeKja3yL15zkQP/V5MG/+c8Zvu43oQkezCl6w3KQHNcrrLEO7Cngi
	 iWFIxjCP3ZdbVoCFfSbPfh9VRupZyLzs20ifmkodpsn3UHsT2fYPPRjSSP+/peBl5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t836Jg3F;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F2460A3803
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F2460A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t836Jg3F
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so4611569b6e.0
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678462; x=1799283262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=t836Jg3Fw82cYTBALXUSpkELHQWmzPgYCtC/jhH7D5gjZ2jol+/CTM0QgnXtsz34nl
         uTgUVA4L6LhmM6Mcu+GnshuQ+02G3VJ8JDwMSOBQaGyxCYYnuj5MwMnTwkAYyF7KMwL/
         ZBwOe5DUWjrB1xUNqd78YVelxw+p3eTfQpZL4C06Iz6pE/TVsumHNvYYTiHyvl+9piJ+
         npaQMYb0VMES+5mSBppvsJi77Z69DCTv9c54JCzBGdF6Vak3XkYAKdeIITv9ByiOHIjc
         U9dq5i5uGYBvWPix84QvJaaKG1kwtKdyU/4lMG7YVDMO8Q3jRNv/Lb+/w09StzPlOXiQ
         Wbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678462; x=1799283262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=T/nauARP+RmW19r2L1VL094xWSG2pbODgttQB/5IaKEsJHfBlzGFymiUJdFLcdrYcU
         hmoH5COfxLMG+6A2PZNEGH674o8QVHuwo8Wfe8vw/271TgotZjMPuR5jd/52+vGMVpUf
         UX6KoBKKRAgDYYZOQ8KWWbCoFcH6zFTtCxUyeGpm4pAZRrzMuY0iOojFE0RSQrSNHr+i
         c6Tf/R4IgpC+ENZui0eX/TslyF9okbjEGiBNJ/3WWUHloq2sNVQaTROhQac7gAFbv9wq
         t9LcnihbOwT9oCNIl9Xa7T+GF47A9sURrN+N+Ym/Fv1Qj4pyvBsCH6FqnTE7TLRn3gxz
         2eQg==
X-Gm-Message-State: AB4q+uHyhE5wG0EEdFHwM13fOCre5SdNtcThoYsLvEqkIErutykgMlzc
	bo6Q28FiMa8obdOjg4dX9xYqHIYPnREDjHC+Iv+Qj0InoYU2M3iEp2Fr
X-Gm-Gg: AZFdTZd/uKOHv4k6oLmUP6Re7bH80nR91NerQmikHYAHmVDeHBWSTE/jdNNYuyqr7jh
	Fe8F1WSZPuKMIbt44LmNVkMvceYcJuFOYr+ukdqdbAVj4P+MLBYEbW5eO3sjyjvhkaKDxlmiKpH
	9R2ucp2T+tGg9kpY+NuVQUaZimlR+TJYjz1R23S7gWssJwzRUWFVy/f0/wHQoczwFbgstaxVZYR
	yJvvTWLm+fvHRLQc5vL8zdFUFkZxoBDcj1fe/6m+1tZD1jTTU2L9+lMaRKLC5rqAKO9oeKZ50/u
	9tL5+KZsFwDoDsPP+A4S2Q8fs7WTgTBfalHOtqoyXcSUcoecZkzjl5N0+NDvV0HDl1VM2YDs+te
	B53FoLBhx26nLuAEIxB0PynrlovLrJx4AhC4GxoKwqALZSHAF+U89E8yXVxPotuuY0N7MzkuHdR
	TvmWQHghkBLSAIiiblZgmRALTUCjKq/HZ7Z3u7CGfuDLMTxeh53H0iK0HU94AntfuMKrPe/OuV+
	orj7jVtGScX3+SDOaj8mj4vh5TU6IcLO86DUEfYpf0H+zWwLJdWDiJcWozcWiB4y2WiVDGrPK9o
	31Jug0lwT/xSRmWQCVtCG/sefd36t2DbK4fTWrGoR7MGWrh67kiwaD2mT/7z0hWz4O5ABgdjObG
	i9z81n44JCOS2FP/zsn24tLMfSdaGBNnuQ4rfp0n7LpuLa2Zl84+vsoemZjVDAUfU3xMUHo3ti4
	lbGxyky6ZD/55fQqa/1JyyA2OoOtxlMHrc45QaE5gZOamPp5aWi8+ehXfdoMVY9gPgHdRzRScrb
	QUYt2+4uv5hSDaUposyj+Mg
X-Received: by 2002:a05:6808:5094:b0:57f:b073:2402 with SMTP id 5614622812f47-5899d0ab36emr23821235b6e.39.1798678462433;
        Wed, 30 Dec 2026 16:54:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:44 -0700
Subject: [PATCH v7 17/25] notifier: Add an SRCU call for events that cannot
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-17-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
 kernel/notifier.c        | 40 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 37 insertions(+), 5 deletions(-)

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
index 55fbd2be7407..c3cc844a3f9f 100644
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
@@ -654,6 +663,27 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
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
+ * Callbacks run in process context under the chain's SRCU read lock and
+ * may block.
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


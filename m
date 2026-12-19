Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720128;
	b=3rI3hy/HyB5HdYV03vzgwopdSNb/RTVCjxgFOCUyPNoESwkbedQJIisxyl0T6iGOQ1JS
	 uDmNJELhnHMnFbewdzHHNa/jT6iY8d1cDglmGZd+x+W7zVD9EQ7ysaDSnLY3GVjizB3HQ
	 1CmdzEVB+Nn+XPv+L0pcwDh4KAz0ENvC4YZ778Ua6eQBlajltink/aAYtEUR5MxKWb+kX
	 W0HNys9AlzIIIMtmF/rfpW9vmTSxAjt9ufjUP7oW814wzxaI5Avl/5Np3gTuA+YlO2jqZ
	 Gv4leJMOnjxnrqlb+h2h4qMQQ3qACwHmgm2xKLABMd1DJkyRklVbiosxVsbkufMT7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
	b=qyQSsuqYl7cVIntfOtFBlzV6Xjt+LGvmL5PFxnQao0z4LNd6gGhTzoOFhdI7qIVY1ZHz
	 D15CeO3qTlncYEtUjLm8ZoMO51tyX5LRzC6BimSApaeYskzTnuNrJfNna0b05pZGAwHH7
	 Pgr2AWqOOFFn/f3hbMUjbwp2gegxvFL1WQg072r5Oy4eFgGojMcuICOcNia49sQnQfCJu
	 wMoJ6Z9gCwIMiyILEesT1x/tDVFcvzhTnDN4/49AG4hLrBEJ0imjnIoPlv/zxr2YAQhu1
	 +fnutyJDapNEaVhI1GKwnfP5yrRRctyZsZMUIPemVtukrKpqGFVMxSFp5y/B0BjtKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0vq2kor;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6210460A2618
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6210460A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0vq2kor
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-512d4493c85so207815fac.3
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720127; x=1798324927; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=v0vq2koryo+I1ci5NLM4+T08nPqCs7TGzNt8dtedgDakNNHyaZYzWjwrLIgOGwrngu
         B32Q9QFAnf2VmoIE9ZBqTjJ4L4rsC2Av4FsTCCtp6Mg9jreXF7RubeIEkNLkoTtiUxKe
         56rv4mEa66ywmF6fr8t++J6BE0s8iP53siDyPxrqxbRm+/1n+ybRivRXeA69WaS+lq8x
         Hgmz5uWtliH65AWRcwFODbDOjMA4ssf9/kihQAjSZielx+KpMv8rKLAXTkeNa7UlieGZ
         7KuvJJJURKxCuONZ5R7FGdHf4jDRoG9/wp8xUgDZZPI3oF3Dvdb0YGNcsI8js3af0c69
         XnNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720127; x=1798324927;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=XjC2BdQrT/vS8eORYFQ3DdFPvSzNLxEyObSBxer1dgL5TGQh5dM+IydhGegaxi74hB
         OIkWG52ceUJKxPZ4aCmI0CP9/qiwIhOlPbdDVsoA1ZrBavqUpDUs+xs1e9xb51dtwis3
         nV8fhj1J+2jqiaWDH+ksCbD03JrOllhD5/luEovK3t5On4XKOa1vzSsZqs/NxNS5WyLu
         q2cukfMO/+00+HTv4A3Wzm2pqNIqQ/fLCRCi4iWKXA7had1aviVdLmSD7eMgWkSWHKkJ
         0rJ1U1j+dXbUXp28xoN028oy4adGxSZtVScsXZHZBb9LH766LyM3AgwVT6NDsSt4cVLJ
         MAvw==
X-Gm-Message-State: AB4q+uE1ElFopOPGaSkUAHzgl/Uz57EznbitKBtFK0OMrnE/+FKvHdlr
	pBooB4bGkOXIvi8p8P93Hpl/dTNegmeRwaLVPZ+GiAUaGHl7h8QALXtCYTua6fV9F5A=
X-Gm-Gg: AZFdTZcee9ZCJu6NDzMuAjEkfKuYZZYtIbYujzsVkulAMXyx6/88RIKn1hxypoXU8MH
	+K3SZe8f+3qUGnT8lyKaM0x7C1wxjMOdDtHA4uJOgbEOpqoNWX61oIduQth9yEVGK/A1lTUaVyM
	EMqU/4Gl7PQBXXRnXtlbLUVF5rLvFwYL6AH55pENRu7uDAYIL8hdvKqz5gcYeZ+XP+KtS+wKp/2
	slAPpz6thIt04miIB6CzQ044BNtTw3t9ar9frT8TMYXsfjilo2kUlo0DKnzIlRStgOK4Xr+XEpu
	yyioCfRiCA+zWFQamx5hRLArUQCdb982swHSx3jy9/JmGCcZvr3Sfh4XF5yHgc0PIwWrl+UoylQ
	1IWwoy+Kkeo041M2ccUTr6doHFk6NpAWtj5yihBVQa1XuoQ2qo9GhInkDtXyXaJ8L/oxrpYvaG8
	My2MQAWuEOYLJ6rvNw3gYcth6jJPdVJMFPZDlSC5XyG75shIoSZgnFvi4WCBtv4RQgX8W60NQtv
	ZE4oVKqprdOazBgMER54HBHMiKKJEcI2KWUuUsroEq2dgIyTzLx8JiKJl0I4ZKN4jvb5hPQoM+s
	KUFpgd4Cx5SerkX3oep1rXVWKeyrCh3Bk5OCjlITTMMAeHeXtLZP4JoUv04ZfQgp1xSgqPcRXFi
	zyNxEoRckbicGnGxlYYqC/wuOHV6qFxhWWmwSUUuprvC+pRaD9WLQvhZ9qoTDbZuj412UGgSChe
	KSNtr3XnPXOoMFmLmnTpqPf0Wgm0hupwcao7Y8XuQTplbjtqT4Bj67RokgmY/8ZMCoiNdW/4RPc
	o4=
X-Received: by 2002:a05:6870:702c:b0:50a:314c:7d74 with SMTP id 586e51a60fabf-512632bbdf7mr2061766fac.0.1797720126846;
        Sat, 19 Dec 2026 14:42:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:48 -0700
Subject: [PATCH v5 17/25] notifier: Add an SRCU call for events that cannot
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-17-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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


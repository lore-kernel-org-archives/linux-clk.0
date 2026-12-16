Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383576;
	b=iVBBmF66CO6gN1ePDdVTgEMQVWX8iIwfbvsYNo2YQr+xQKwhERoBZE2vmZNyPlECSGkY
	 3/qnIuFendbJCBHtjzW7sRt0qF3fPryP4IUSCgmYR+z97BfmWFDRc7R/8BmPho0vGaVRd
	 i0/ezF5ZvSpWFX8zy4qohNSBzR2KZZknhg/i9izfUu5PW7iGKNF75pYeaZxxk8OEzGYwc
	 rStKVU+RPttv47pTogXCEeONH4qtQ/UflCQBZxhb3E7QaoCLCzcVid7G8Cg5Au5yZ6TUP
	 2JfbNCmGnEj8HtEZUG/uWaZAU28ihGljFzG8Cin97YPVdlt+hafijmzmLeuvBZ3OtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
	b=5nhfRyylos2HsL4/kBoaPj+c/TUDvl/cSbu9U/bFJOhl55VGROvDeGxLO1YvkaZySUAk
	 SUhr+i7riEfwaV/0IKe9ki687wppNGCkEQEwf0mqcjHkgR2apmOoXAmmeNmjn1MIGVNaf
	 a9hJW82S3n86TTqTvd+PWZXvgbsx9qsANB3Q9IQNhqR/2deOK2dKeeSGtGyqGTGG5r1Qx
	 eGgmfySoMOEYSqrQkPMMXJAFBrYNWOglhV0tYs85l7w0S6ysXmTPZLD17I5JiXI2K0OT+
	 mTmXGYZT33l+bP4sWOY8QA1tfrKY1Ff5rYu0mre3rC16G1DwgPhSgCVAffpmFDLRQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4bOwb6Y;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8F4606A321
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE8F4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4bOwb6Y
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8643d4fae53so587740a34.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383575; x=1797988375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=T4bOwb6YJU2nDHtIls0+NFOdtga6jcBpj8q1pu/nUrinZfuZ0kLDPXuNJuQnD5engj
         4fFVmcG36Ii1uBDpgcT9nIQ2knu9W0b70m6tOB39X0XYp1+5XYjXLAqzCmuRFfkZGobQ
         dmExf0+sQ9P7WHEgytfpOcU/8ACG9z6rKhcmPlOfoj2+79IXiEpw+9U4PIZX2c4jAPzB
         iy9wa7hRCADwKc+fHUiCz8Xwj0ABF86ZG8Oem7qM9R++bBxyxadtTaQURvP105tuSM+H
         YZlEWWN86lK0w6ou8eSY5pdbLSQJH85yy3MK/HtZgbOlr1aXQ+EfOOj3KNnAlmxImDWX
         tjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383575; x=1797988375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=bPBHnW+B2H0BGsa0p5s/3wEADgPS+Y5EgycTTIU6mdrcc6At116wjDn4ljpnio8LzN
         n6geVcucgvXLpS26w3WsmXMfiGVJ8uufcHsXZQ9gnbv0eyMUJj007sDt5uZ0R3Ipseim
         YV4vUD644j2svVFCMiAubabSn0hDmxRSSUZ+32j31UxkByY+DIMqFB9iLceUWIVBvVjB
         bq48B+bO484zbj1e5EmQm1Ii8gEwzpJ2wP4rx+4C+TiOgoOGEqk+1fVqZGJVgpehducA
         6089tMIOY8LCQKzSZf1CeMkh1M77ZUoRB4KF/KppXSdHCEFnWG0CUO8REaKRRX9hCL+O
         5rYA==
X-Gm-Message-State: AB4q+uHEAZLDJ/3kFDO0vZMeYZpWGx+3b8Vn2DrRmqhGHzEZY1k1Qy/d
	PR1JJUUEyyMhEuAetPkLsr8BbydqeJNRBWwn7wRfVdckMu48T/rRKDCspwxUK4ldOsc=
X-Gm-Gg: AZFdTZecgC6SpW6IOBWZfcWnK+FeXtSTYLPaWTZfILJ3vSKrfCVcwtWZsoqzX+xhlR7
	4FBrcS5FrSyRhmorqV4FNH1DW7zC6s4TEo5UvnPhBYibO+iUeC8bfPB87Pxijpl/RuLHoso/pit
	4M/6mIxyQDjmHJDyBwt4sKRAHZdf0m5fcmAyAvwWl9q6BK2QGYr1W1wLE5zfdtR9BsxSkgHP4H7
	fKRKmgLnWQ+ZLh/FeGgcPzMEwr9LfRJADannESlGaGfHoShU1610PW0PXJFkAk7YIvjXMsbTH/U
	BvJ37FYrrp53URC3cZKRRVGexwF+TFb/dc1IVU7X4bg08BO8rsoNAxcockjwKptEZzE3WTL2aqB
	2mhSjLYxUgdrlebeV3IOMD9mT/2rQ4DmaOkO6IyYJpRQhZdgLbs4PySJGtNAlaZFvr8mYgR687D
	GSPsylFfgZOmMXkxKPFAFCptrxGOLhMTZWrIzEhmrIXe4MymhTyoQDqVuhq/I9dB5GFBdlSF2c9
	FNV2Fk2D7ZBcyoMLTxnoJ8wMCrhhGqkO/cFsy89HgulfJDq7L7BRS1aAm8PtsAGUzTcL8qPhyVn
	V6+w9gey7u6Yx9mFTI49NuVhcWTHj6GgkeZeLOBdbY+MHxvN7oBeiIn3KtdNv1b2ihU1cjrexsc
	pnYI946HKlAi9UYBeCS7AdnwK0ZLsGTY23gy5HiGXQwiz1kHpWYO29VTbzdJafQ8U3xuc6XkiP7
	RNgxClGNspqSLlhDqSDHsLMqM8D5gPNwgADTayivzL2XKv1/jUoj6fNBSvLkNyf3VhiAVFKRg7+
	fRa89TsBhvOw15PEORnjYhv
X-Received: by 2002:a4a:ee10:0:b0:71b:1d8c:af83 with SMTP id 006d021491bc7-71fd93fe469mr591946eaf.0.1797383574730;
        Tue, 15 Dec 2026 17:12:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:26 -0700
Subject: [PATCH v4 15/20] notifier: Add an SRCU call for events that cannot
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-15-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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


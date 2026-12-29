Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506117;
	b=wahFk8YCLvI3Lqs9mslFx0hyzEpmv1nDQLDehlOJ7YVZaECrNx7dwKel3N5/kshvEQBF
	 duT/KZn9SxJWw4M/j/RE2cs9xlTi1JRTTZpkfL2IC09QcK9oIbIRN8IFSMSAh6HJtkwwr
	 pS+uk9ZPtpNoe8S8dR4rIB41SzUOfPHOVeOlzgOCb0VLU8BTgy0bUcgSTyZNaXQq/en8L
	 xbLnM+1teERJhFTBvzRRRDHqm/x+mBQMm0caB7YyJ3OPuCdfnjCgUJAJNltlqQfIHTUHA
	 JxU0DhHlGUXF4xW7be3lDcprcJqav1Bd/Jdrz3o0rIqGTH68yiJZxdaSh+uRvpSCgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
	b=ry8WTwvb++yyu4KpQjUgE0H0hdLrB8pbxYErSPkA7h94Dk76WZ1dAJNeXNo4zCfU3bx4
	 gwZzC4qPp1Za0sC5ynrOZrTERCR3j73QEMGK28Md+wVRvtXpd597Zh/+k9A564nYHH7qu
	 ux0SxCNZ5TTY4aiPL7zji2KWa1spnRjcQyo+NK1RSkWjAgXWWpHQO+fgGtzsT1NmcrGCH
	 LhrflNx+F0yjiWAMJ1yhzf0MXgbvxS/86JYCdMP3UQvJBc9X5WgyPB0J6O8welIgocT4/
	 KljQOFCtDn7IlBqNasIOU+P8gpFHA+nzF74OTtUTTqKMy2JzGqwqAcGAY+oQH6a3vMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyBfTQkC;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8DA606A6B5
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8DA606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyBfTQkC
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-731aea7597eso4581276eaf.1
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506116; x=1799110916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
        b=CyBfTQkC09YsqlizhfJH0p9ImCVg+WJTdQUiMYv8fQ4MkX53qzzw5fWA6GNv/g0jnI
         qZzJC0IdCgGhaBQtqZ5XPpunDVU5NdkOlvWL1CERyD2IHfdqYGZ5f7XbJBewt4EaekDV
         yMWuE+dW1azp8iZOgiNBpB1uWjc3tmq6wvwRtoe2aAU0duPkFzY2IJIBhTMDbfa65WHg
         GpUw0olSN8y4OSgV/eBGXbDC18Imt6ovvf+VF9gwWIaEZbQ0+0SLS25AjqbnL1srGDhK
         Pv44SdRyl5coIJOpXlZHH+p7bFYAOBmOWcwfLpIu/eaBBMIWRGIeIkU0AQvLAvFF2WPE
         dbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506116; x=1799110916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0aVlRTrtkJhpnt4uFc46A7LjY9S7pd3dv2PbUc0j8k=;
        b=IfV7rRs5JYQm206my99r7uPE7R6iwHd5GK4TgcbLG0K8eh49Fhoiq2vQvmdvPciwWg
         hhcaZjU6/vNKIRP+VQMHs5TMW2xvcvYFTC+eF29HIYFlXaKzfmChBbAMfKaVrfTXKYfe
         J6bQKqGz7QunqTHtwqA/UASUMk09qTuhX06FPP39rLQo5TzOR+E0nBc5EjZjpJ8V/erM
         kmhxFQKwmDaL/kyWDCsGkmqq6KwiKAjhfJ3hTxccnKKMSkrcnG8Qo83tpwyUYlfeQX4E
         vK3jGuT0RcB8nnkqHhvHNu9NasBcvG+78YFqiC8Cx+x6dRhnDfnPnbpzK5vI0dNS/oHq
         ++NQ==
X-Gm-Message-State: AB4q+uHFUF90Uy+eCfDrWo5PSHouUhwyOcV+XJoVP2UAmFzbabH9ONFE
	Ogc9a7asD0RSL9LRX7oJb67dfH8CZyJH3ezE3+ocdnGEe/xFahLcZowC
X-Gm-Gg: AZFdTZf9pfo26Pw/NsgsJYRMrwkv7Fr4paxZEEk5egPvzkeBQGr3T8d2hWrpJAB132d
	GCup5kV7u40H7DvTlwL3vE6aFjxqOyS7jfzi3l8vcG7BYwlY9QwUgSERui6gsEHSwMW6pHKUVoL
	xgMvKFXUNKTfPI4uFPea5lxd20mny7MRrdJNK3k5z/kc3pw7YYq1nwEBRfFKL2cUX1MbeBkOb3A
	KH9IKYfoFOm/mALeJWJIku7KYJ2NHt1asMy54AeKTbxb8S6GN7PrLo9BhohiT/pGqMJYAws3QV8
	viHxSq4m+BEfoF2w0RwbXA/lavYGHm4dmOjlw3FxeNwNJu83I7y0VpAsvdgX8qRqdtB8joUzYnI
	QqZKTlq7YaCy9TjeMRBWA4ifeb6MCH7ltZdLCAGSPEHNqB6djPmqsjwg9EB1Hb6OOqstArTgbTx
	Lc/wqvlglPmTtm9DjY+oj/A9hCkXvIh/+9sH8NjeSdNBjWifF4LGNl0H/3SBwQvEz9FNpQohVIq
	UvXoUfRz0VU71ZBGYErnIfmmx9ZVdQlsb9GCY3X10IKIWl0K3zQoOHL0/q6rOnbX2BnsIZyReSx
	N4E1BcZTTI+GFihYTc+E/S8Qi5daT1lgBG556EqpMceD6a/L/Y7KTxa+D6/CZPKn/jKuSssFgi0
	MaFxd9K2GJvAgBthIe40s+n72rBveHSS3sbTJnqcQq3GLpPRlVWHC9TkiDLJUe2rDXbfxEXXipi
	iDwSOEDVC9YzbZke1IiMIgKVkbyOwZu7CY+7ueXqBoNux8pO+OAe4k4MeB3//EtnQMgGAC8WH9o
	kK/
X-Received: by 2002:a05:6820:624:b0:71c:562c:51a7 with SMTP id 006d021491bc7-73abcd628c0mr13041685eaf.5.1798506115767;
        Mon, 28 Dec 2026 17:01:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:25 -0700
Subject: [PATCH v6 18/25] clk: Deliver completion notifications even after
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-18-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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


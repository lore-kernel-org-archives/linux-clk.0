Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899360;
	b=gc2N10DHKhP/1hTLCO+dugzJeiKFVKGXNH8/fM78v/jpVoVHYUNYfcwIRTG/TcdLRQa2
	 UHrnR4GzRaeOB1+4hdCJ2TGRkZnnDMJzJV+lOONZvcUQoeFzhv8tEyPNS9yIhUam6onJa
	 2tHwpJYg4p2H+GdBSdisJ1yg30cA4pC3Y3k+cPdURTQZT3n8wCNi5sBiDNTkldDah5WuZ
	 uZcEnfPgA0Ocl5C/1Bw1Ebr0QBa3m4L6xZygyCHS9p5ouYa5sJ9kUAuoD0fwIft5ZO6bQ
	 8GjvPElJzBGkKPm08XMWeq6reylW9oDG7ze4qdAb1A1JatKcGMJh+njvNkmGe+l8nLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
	b=JiLqbAguKqA50y0kICWsnWAgBe282ZDiwNmykIm0Wc4I/knbDVWiWM3eRMEN176Q44w2
	 kdaHggxVbFxQiYgaRKJStI810keYASRZ/AtdNsbQ+4bcZ0gcVYT8XWOJSQEF02BI4jYg2
	 SVoMKaGks3eViOd5K84TBmc8aTOmRkHUXU0Uxoyx8stkKP2PrcYg8640MS0roz1Zv7SEx
	 BR5aMedp4tpR/l0zB96tMgQyOqlYZQD1cmc+s2EyrMaKbAGg5j3ZtdFXLZ6+L2wQS5kLQ
	 VeLjq0nDBcemjYaz1+C5iYzAvOu67GTP/ZRz8n8kl+YdXXsMDi/Ud0Mrg4FzBJIJ7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmmS55oB;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFD5606A323
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 10:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFD5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmmS55oB
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6d290b10a35so868870eaf.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899359; x=1797504159; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
        b=cmmS55oBk1rPGte9foa0FK2sNWjg4OC38AT08t21rwR5Xmcly5LaUht+zbFLKxabZq
         ahO6YFCEb15TzHMk/AaZIPb9Ugko8tkxj/ieuku8NQ10Vtn/uT8UZa1KV7YJ48svgjsC
         XnFu8iH8hHitD82AxWHGF/zk2vN8O+nc3MWuNfAad4IWupany5jPVo+Efhj5moKLtyML
         HxzODosfaE/evJsmn72k2NMJVSYdfviE0hbeqNc6pcq/mCyCrj+L5MDy20quPBut0AUT
         BZ/Yt6gjFfM+Qutv5EsJnCjcPTfe/UFoCjKrDw5TU3mI8S8aGE/wkjZ01pqeAbG/QeZk
         PuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899359; x=1797504159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ipbwVbsjiPuyEYD4SggmRAFKFXs91voZQ44UJCO9Eus=;
        b=R6SMGt/VTuPPmfi18TU5Xw+24o4gAfF83PbD9Mi3dJ3rH72UBlyjtA+jEI7uPk8cfY
         2kFkXWm7xs3ou4YigEp6wDYdOdINXTaGHgYSW8FB8uf0e8HaHV8IWq/AS/UoAeYOern9
         mjf3oX0Xrk7lV9xe0bLaoPIWmZjtNggOyh0nNyF8gRe4vGyuTe5rIvUs7okWt5lpf564
         I7rW71EwGxBWEFPlc/48NuA+PkLTmlscIvyS/mXc3iPZZAt2oa5JgNVEO1VaIFqAHrG1
         ZZZZU933pi7upFLUxDTbT7vTbcE5Ixsw7iMDanE/TiXqZ8qAF/lPYtPAY05yo1tkWln2
         Bj2Q==
X-Forwarded-Encrypted: i=1; AL+hErGGavUB/tKYq721HgszNi+T48dQStWpF6qPOx4Y/6DMWReXOBjlui9Xt7a+prkpfNByG6yaG3JSO8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i5A5afxQzfX9JEaIa5PeSX8ZEKvHzoNiEb+SZ+jE0bTCtRJFg
	u92vtqTMg6HGHa3fl35dXq/j4Lsu5oxDbkRunV8d5Vw93O7MKwJkyP3v
X-Gm-Gg: AZFdTZfr/ROUg24yuCeMVNJ0DSLHVs7Khldrc2PibfCEvEBmzQJArV7DZOZDRbafn9Q
	wiXg4e9OBM8METNd1IkxdHKIJbH8EY2Ez9YbYftfo7VDQbsy7f43oEfpSZByNIg8N3s/o9HcrOY
	f3HZfyOKKvJTAG/jsUgBeal4deheMQNjdzCk90fUDfyLVqn4ueW2s1XUlyjbrn0DjHoOreF2KFf
	oTo9OrjI9QFFgkwBca/pTRIKg6kaNpxw/qzS43RMokPtH/A8r4jlxLs6odN4w0F/pjEGRhJygVh
	pNVb9SBTkCwme59k1Ekm7veuyQpZjq0unErp2+7XkynhULutRAL8UIv8uaiBwYy0lWVxE4oV1uA
	PUXDyOjq5S+ucn6HPTzIa22U1EDosHFzB+p1/LVl1WKRkG0q82P0Jv2aPKxE+17ZcCgX7fIiipl
	/Zh2iESPzUz4dn3AS5sVqoT/LGxlxevN7WNExXSsw5oHz/+dFdx0QifGTyxdTptQ0uETF+eFh4a
	K1WXnvG5gZ+K4e+EO6rfEM6W3Y4fwlXTg/1Wj9qkUvQYncWNN/oFlmacSk0SI6ktTt/O2NXtaRQ
	i2jhJYvOlZC5rBOMH9nvuO+NNWTsOpV9Rlzydi7FFxSPkn1tO903tTEWkaylZIIRojiIc1CmwwC
	8rG5c7ANwVngM7epLR1ao9Uf3E7qjwNTZbHa4mt94qxJy6wik8/p0xQLTSvR4DzvCYzplPWFzjx
	6JgKEDLZxEhCEwuIFIQKP39BYw8kC0FPb8XgR+u1nppYDp2097j2NRSkGDqwp+mr43DWcOQnQ51
	uLHqPl+8KTJmlo51Ka1kpLx8Q==
X-Received: by 2002:a05:6820:c450:10b0:71a:f167:1cc5 with SMTP id 006d021491bc7-71c299e59dfmr3127723eaf.38.1796899359111;
        Thu, 10 Dec 2026 02:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm5171139eaf.0.2026.12.10.02.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:42:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/2] clk: send abort notifications when a parent change
 is vetoed
Date: Thu, 10 Dec 2026 03:42:30 -0700
Message-Id: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr0K6dtQZEgKuvIdh0ZYBqlBIWwmGc
 HdbvIDJbN78mZe/Cc/OsBe3bBOOF+PNZCPQKRO6l7ZjME1kQVcq8EoI/q1GE0APL5ilYxtAqsk
 FWBBURTlJXeZNgyIKZsetWQ/5o/5x/H6yDsmYLpT0DMpJq/u0itJLElteQ4p748PkPke5BZPmr
 x5xEKjKCyyxJGr1vRulGc56GkW97/sXvTGbovUAAAA=
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a clock notifier vetoes a parent change, clk_set_parent() returns
without sending ABORT_RATE_CHANGE, so notifiers that accepted the
change are never told that it was cancelled. The caller also gets the
positive notifier return value instead of an errno.

The first patch handles a vetoed parent change the way clk_set_rate()
handles a vetoed rate change: the whole subtree is told about the
proposed change and then that it was aborted, with the same rates, and
the caller gets -EBUSY. The second patch adds KUnit tests for a mux
notifier that vetoes the change itself, one that accepts it before
another notifier vetoes it, and a notifier on a child of the mux.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (2):
      clk: send abort notifications when a parent change is vetoed
      clk: tests: Add tests for vetoed parent changes

 drivers/clk/clk.c      |  38 +++++++-----
 drivers/clk/clk_test.c | 165 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 187 insertions(+), 16 deletions(-)
---
base-commit: c3c3f8335c27dbba9bdd330ff30250380f67fac1
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


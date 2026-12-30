Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669859;
	b=BKYUoDKkAM25Xlo4lOmCUAHEsAC7lfn+0xoqC2MBea6g/ukqdEswy3AuQgNLoHW8t0lF
	 oTsVmIsaqZTt3SH8M12y06QghcyA8Ml686HlR/IeOqf/Ij5aH8TCHz+3xNkyI1NOnWq9W
	 LvQODpZEWO94GwWSBSKooycVThEiKnXUkhDGTnuOTYsjncr+ofiyMwOMwcN6sRd2uT66B
	 2kqXHKSZbH5uUl8t6otacW6+oi7ybjHpVYK9I0ck6eqNIOiG/Hoe4dALMSPLweFQaB/T/
	 NprbcrmNhpdMKRGgRtlbs62uek1N4zBKY68e194G9uWO7mawtvBt34wasTvs3ftRDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
	b=GN5B6DCJtz1KVKzyBWjH8XxKB6soyHcG/GKDUis8YK9H+vHEgME4EeBysYJOb1C/9ACM
	 +GqHZB9WWyRYq0k6pPQxg9ZfbTn4BPbSNrw+wIsMuuDrQPIvz1ZDYl+WAiSx2LVAptdXV
	 G/TyQz2IgjfaRvzqm+04Tx9AQxxkU+McrA36NvmUtL10Dq6b/jL3viPQLYTGx9WXUZ7cj
	 QqtTUCIlbjM7gaIMYXbvvqbbOv/sf1cBYZs+CXyYog5VKR+fOQj4uHp0hhDQGQl8Sk4ik
	 /F2jFylcrETh+l34MpsWTSxAiNmvAYZBEQxmyGWzpseQHD56+7QmGBYnoNx9B/y/Sgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E11606A686
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E11606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5276551f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=FJCjaLio0wEKFEcr3EV2rPvpSYzC9I/q0vo5Z6Y2jH+IHSLScSWoppAbAANDRA8wpo
         barrVOKyilw5rlT/7PM6gVcrjrsfkXdg9VSLIb5hqll9VxTgKU6D6OjaSO/FOZMNcEZZ
         PuC3lBYvb/MZKtXENRfTustECyDzsCTFo80LFzuxr0KeRmlwfSgIZ9i56PGe56A/mLUv
         lHrP3l85yctVy7jZJ6wEEFR+wIInFdCl69Bt3ZqkmSbogXBIh6fFkeUqNe9r1oiUVKq3
         g101r7NaztSjNQzz0X9XJNxwX/gfhwkfoptahB5yj/rDFCv0jnNvljtwiEfi2/keBJv9
         fyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=WfOQEikUUfEkd8jXM6n2wS/xPorJ5m6s09MjT2HOs6D+4a+63TKxJU9+tMnO4b0kJz
         kLmc+5fX8715JDdrhRqvAWbIF22SYWdPEfdLsUIr+H4XbiH61Sbtb1m68QNLLR5LQaP+
         vOtSaEbudVCkX1BxiJ0wvJjPh8yJTOWRcrVjJJrtYMOxQ1YTXjjt4WrNATu0lrUIoRTK
         1HNHCSreh+wFl2EWMdYDc6bWi3vE7WTjmuo5jkHyPgPvbPYZA87X+TQ8+su6Hw+cc0aH
         1RmxGo9DMrLK60JyxqvESfHSjbsNRq2PYXn/MZ0OyWedaCxAwRW70lmZ4+duDOdlqMJL
         ip3Q==
X-Forwarded-Encrypted: i=1; AL+hErFB5gVHR87CIwcKpj88FCo0gQa2++TTaM3n39KOVOHaHXzv7B8qXaxoUghlxHzGK8iRrEaNeQ6ljao=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHGw86E7cH3NY/idBrkge3sqJLnKB1K0io4735xVg8eKtShUXh
	KfaELg4rcOhUsib3qQdQRmzqm9BXV3uDZ7lI77nSwYD9LRot38AmeU8v8Bee4MV1I4o=
X-Gm-Gg: AZFdTZc1YIZ8ttNO0g4OOIAm4Dh/8X/1cSPJioYBVqg9J9reoQPy60j5ToEQDKTxyDJ
	P2vueyAIwgph0rOew/xj+6zQiURR/58Gd007vZWcuLjZifegBcEA/Zy7DqzMiB8QKq+nEeeRPok
	z3ApUSjhUPV5he/JNjAPrIH9XjLwAKm142z7QB/dmJRqkMVYhcsVFugsLoaZjSeuUSCi4l0PPMx
	dwV/mNTMQOv7IKMA8SoNBIgrC47c2DAIfOtBmQ5j8BgEfFO/5iTznubSEWppKYdH7AM6NBxfwzi
	C7nMSIUdhal6RPC7xI3/CHBmg2q0zWZ0Z+mDfBkMlJgr9eGZG7P1jasSLs3VFHVl9SC3fWadGj8
	ufNXeCF7JjdgmQH7Ey32QmLFv1qvcdTaYp0W4TFrryn2h8g4UiBu4AobelNAGn5yM91K4Bd2ubk
	cN5v3Hzj9D9yWhKsE90FR9PnAC6KiY6MhRZmqAZiqK9/f869Z8HsCEZYzvvMh+8SXoNYThRkndJ
	tGDpF2d22elSXGEQJJORDL9rSV9bCaX2CGmqpKbUgNo4eEOhd3vc2hdCEetSYjFbMGtyQTwNfnX
	HPja8A6xxJgCVT2NSblmSeXCNIRgZq8xmtD5ivlXe0Cr0WTGN/X3oln1z6SLd3ax9dajnw==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0


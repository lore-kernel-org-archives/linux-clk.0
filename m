Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620733;
	b=IgM4+VvzOt9ARpBKWZztRVle23zuQV82693/7OWLgyBSEWoxT79WM078nzZ0JlkbGEAd
	 OcQKxRHBmj+M0yY7xTT39NKd50lRs4C+dGlPPqo/fOwLGtQxrjou5MlFfuNIjoF+yriwP
	 HlftxNqiEE6OFVeNlWgrmFAuHkhx/T6Mad4bThRsj326p6DqzgKq7u9rbIcoEtHknKBKX
	 4NzE8vmBotVqeLsOmPtc/gaesHzHAQC8c2DAUFhfoGEd2/BVBdSDPJcS1pxRJS7vFtH/v
	 XMTJeekz4f67Dv6SQ2GNtWzYBrTqlJnfCm4YGu6hSaHLRgJYhp0fHJyn0saA9be41rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
	b=VEgS+e/pvbAFKcukQ5gAgm1NSWKnCDc3nb3aDwiR/vmONkqn/HXAkSiY7F8qN65fm90A
	 LSkkUEfASBIq/SaWlR++YORHGyo3U3PRVuKiPa/3RI6JF91Mf2cacJiuorsArG5dXYcsR
	 SSkHuqRXKTydEDVLXFxdsJ5QEveDRvKupwcfp8zptU7eP1RFq6qUWxoY3ZWYTMoMUd6au
	 ph+Xr8qJ68glM7RcoPm7itaW5A69Sg6uMFjHtGHnFEs7LiyFjGIH1mAEYH28hWqe9mQmT
	 ec3zI/3kP6FjwhGkKV8P5t+A6gefdp2v0K8n4S3m2pPVyFHr4pRZOTzq6cNhj1+qwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lJRzT7EW;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F19606A336
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F19606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lJRzT7EW
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1620222f8f.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620732; x=1798225532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=lJRzT7EWDVV/Jr/1DHci1GxQZVNVI5kz8i8jcYrvlGNrsEq3Yuw8q0pmyXx0G7lgfc
         2EimhyrtO84yAMsr7iLebv5F0988zF9LK82lCyt+iJIRQwYQO96sQ3IdjHcPl5po+Gt3
         KngnE+Wp74KIc+fvIL/zGrbCAwSLPOC1G8pW4ba0xcvY4U9bDHkGvlDXfxUGXKTHtl38
         A0EZZQcsFcEvNqnb9iueN23y56qiq/IgLw1WiG9K9DsmIT+dgw97TKwtMwEDN11kG8pT
         L6mfayR4n6GI6QYLmylzmGne5hQddy2SO98Lf0v3yDErkB9c6BYr6evdel69NM6qjqm2
         oz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620732; x=1798225532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=Bi1tN1npHc8yHngSdsjGdVMvl/kLiX4HFKCZuKDhlQ2H1me7IC3UmeBci0jqQgRT8R
         RjzDutGPnz8TEkRo5QW6j7pVpwk7RhkdDQEeIt8U+vkzYXUYDc0Nbkk2/SEPL/Bi6hOO
         z8ohl1RYKVFd9iZQozWYSLQsKPj0EJl7QtaJGZ6gtOBDSxaaQSJGhKRv0gADYupi031I
         eyHTk3f9ZXXmMLcvVKfyWZ2jiZS+oiOw1fK9THokx8gglb37hefjmV9R3cHm1mwGKtP/
         VOHdGY0u7PIyR5cVuA7d3oNnHTVa45J15VJEW1ZTXdqSESxCBgxTLXl9vuEbDxedRpGZ
         SnWA==
X-Forwarded-Encrypted: i=1; AL+hErHiDrpOe2aG/tKpNU7UDbGvKQG5y1hRUC8/QHzuvlJG44oqAdG/kBSa8+xxymtYNSYBYZLdwZRsnRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uETqs4EKwGocM4E3+S5Hyq09Ei59EaQQVqzReVbiUwaxIBYs1vG
	HtKd0lmM7KfqqN1xMquRVoWGS3kHPUuakAwm+zz/UxsPXcg+1JU7zXfzBBlr815wlYw=
X-Gm-Gg: AZFdTZe4Vs/z3XDj7EfaT6VEw1Q3SHDmqpuAFGmyRGbXNp5hHfQ6TAhEVwy/8a8g13d
	0FtQrD/QPY0OOv/d4X9Jr5vpXQGgApvtMAdAh2ClFTYgn2q2ZYAAqwAOZhA1/gAbjhrGzxGho5Z
	nh1Qb281leBtX6Ab0LzRs4eFMC0I6xTein3EOzmrqvq3P8d2S/yo+39RdjWnqOUojJp9hFHeImC
	ulRstjaoe3KBUkr1OT4yZirGJtxzXwT6LufcpoHwn1wxkNmqBy7LysjRD0rlBsxIVMqgn3yaPA+
	HVHy81JrxP+O7hgYL5VjHMT/vUnWf+ilsyMyRXSC/Gih4Ks9hMXG5U1Vnd3HxtR99r4UkirI+Rg
	fGxDCBnhvF20DUmczeoxs/UvacphjL2ned07yApfuah+17lsF+LOczJCygFezCWKVpoFX+EokDB
	SSnyyzUmrZb95KqVJ1CUlvTM4Gs9op3khL6ihvtx90M0IgtGt8VerXHJiD+olXVMbKFgJBhrLiL
	GK7anIJXZK+N3FhsOpuqTrCrLkfuACbrNOX49DHaDWsnAkWExNxjIsuBUzpBUNoJV7a1iBxQLFX
	56hMuj0t2mg67IuVRC/E7IRK+R9nKSF8VC/sJdPYirb4hA0q+z8RYgn73b+e01yBNLybXUgB6OP
	uf/EXujzkcd4TcgE=
X-Received: by 2002:a05:6000:4545:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4ec1df53f8fmr8627355f8f.20.1797620731845;
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm23469479f8f.39.2026.12.18.11.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:15 +0100
Subject: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=yBVJujqMS0npfA6ycbE4Jyb9JSZLdp4C16ddfSKQdgI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza9Xir1ffqlytszZnqaLy8tPlBpIBdeEqi1dnPv75
 Ptk7aptHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIgQcjw5IsvUpJ+YlWhusL
 bHW+MZ+oDqqWKDMvu9NpzcS0yLPWiuG/O0NZRPHCJs3Pn9gT2KflLN+Sk/akKOzIinnBzDo7vr3
 gAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index e33f99c29f9b..e21057e036d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4094,6 +4094,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);

-- 
2.53.0


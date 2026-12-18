Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620729;
	b=GeZACDlc6zlApjeaGLUpvB8SiuOe3FKRhpbqqkHcj8XLiZMasc0bmccKC+sovTgwrzge
	 JRAv13JssiN7q5nZnN34mjPR7ZFy0kJjWTySyfmcA2dTEjS0dA9Qlhgqa9Kj4/1OJbwtk
	 +G2pn/gQdKXhiY03RatOpMRpprKky+MjSqP87hclfHGLqX9sgjBXFENd5EkufbhnEdvfR
	 7VJUpFzmnrQVN6mXnEMIfFxRrK7VYtRsXW8C6OEJXjungmmEn26w54QRBJO5tSNltIaa6
	 RZ6cYKEnHId2J5aPnlZD5ggeNRasNcUejWNcza0JWpCBfsQM+WXTQyHjewxtGZ2igrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
	b=NML9hB179SEeuyvqkIsK4aJ11e72fMAkMAQjZtPTjAXj8YZKjatjy3n5ITi9AGP80tXX
	 AThTyz5lvV1efxXV82P3VXUMSKh33OU+YMHqKlm4h3CijJxHSNvPQz0GIO3fWXEBMKlmC
	 TD5F9oW9WFr1Jt41GKXtLNL5n+79+TLsT9ku2aRuE7ZY+kLr2suFDgHrqBOTGy+1o3fHV
	 crKRMR9qWeflgi80kE4q4djShfiwC9jFplILYZNGBpNqqITSeYlQO4bhnF1d5mVxvSD3n
	 uNVieMa4ixtnL/AG9MLFOYEEkaJUWRbeK4+kU+qaiA2EueYqIXH039yEbF8ExBP+4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6766A606A69C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 19:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6766A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso758518f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=pOIzcqHZo5e0I3uvQh3LEuEDpxZI7cucM83/AHQP7PE5gnr/qxij00mMQJxasTVS8C
         n9dEJPQyoW/7mmAbd6/BOwn3AECnP+cnU4L6Nvz0zDMeSRr5pg7tl5g9oMXgXY9Ktt9n
         FzkZ0rC73XZUIAFJC6uOXiCJBkc3qHCtziSb1lxtTg8gVrcsVFkcwhOEDbn+fgmu1Det
         KSDO8VPMqCbwgL9lTVGk4GwsJzJQnUjyziUq37qn+LluuwIiNPXsltdPw8D2tYS+qXdz
         vCp5vqjy1tkSMMDPJgIi7kfuNLOP9TG9FgZrIJv8UUCuWjV/b3bh0CNCcsO1j9FxCrjf
         VrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=stUDnSINHZloQz+3VqKhgeC0ziWNUn7T3uA6EWO51I+MIyLZ1+VOR7qzao0B6mqEqT
         RDUyPrNOroAjD1KsRKU/U31R61vFBkqzDgfz+x4cnrU82k1XNXi7nU8Ar60OjyvOyV47
         qxkzlmh454WZKkFxSOPn1A/wHYwCYV93++iLlIRH7HqvS/Ls6uNkr+i676y+FU4lj5+6
         76gDuadu0uOeOF+gHSPWTPyX9er1WFEPIsiqP/whxMOPBUykZUKD0S09dbQbowk5YxPI
         MeqximkaJcwJKdyg2O+wPhPN9e3zsPHNrtKiia886c2BEBwVlPIYKjt/27ultRRPr5lc
         swpQ==
X-Forwarded-Encrypted: i=1; AL+hErENsdTBN6jORY58UK66AzrqSRVMa/82klrPqZu8M8P4YRwJsf5ryndHrZ60vHketDS08Gu/dsJlqPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5jmebYuEtqPqHGpWpzrUZFeiTt9kEbLzCnJcGAz5EEA/NjkPp
	hwiXxRVWu1Tl3UAEPvXm4chJRTLxlzTBeGAzEXDUeGCgxcM8P/ivTxxhuGCnvv7AQI8=
X-Gm-Gg: AZFdTZd7dJvSjZDhj4xEHYqHf53vtfO1Xlda1NYdL0EsZsHLWKVywV0W0lGBYtJ7/9b
	/JEEWJVsh5ZxtZQzflKqNR5ZARTviu4msDbu0tmvm3xNBHbNiUbGeCltyX95Uzt8+3j0g02qABZ
	RyxI6/6z8rBQI/ugVSLqUGc/abhzm4Mr6Ep4wV1kzL9Cl7THCK27Xza19I7HqyLs7J3QdnK1uvG
	nmf3GaQMypnGepx7SB1CgRDJzForcQbhaRh4WvpviluLiTH6f5NyJotqfXjG48wIe7/lRN/vJfq
	6soUiGlrr/HDcpOQaX4C8dAxcflhFB5/fLXPg9Q+YmwGb881hpZ6/MDehEZRnRTJbbLqIUET0KF
	67i2paX/F9vnnRrigJ5U0BcAlQ59SdnUqrslSTKFqBf+JEZ4kQeAeFEK1ACg87yjc/H8BFllMFU
	yvZrNhPPImIUeFkgmogW8J/mRxlvZDZgr5CvjPh4+Wf0YwzgTU9Gm9fXgnnqNb9lkBXvB0sJAi8
	xy2r69mkE+U2V11TU51ncf3mxPCfLOROxlUurGaMOQyD2QTz+3QmIUHqTT+UntM9r530dUCdOHj
	bN4rjJCVglznGttf9U8N4yvBwRMGXhOobLCA28WZvPbm1g/wM+BqrG5A8TR8KUJCc8h2/g==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


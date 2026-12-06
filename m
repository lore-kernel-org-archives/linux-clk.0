Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524945;
	b=h6fqy8WQvwjd2weS6kiVH/lArTRIP/8NuPWM6TuYCY4poZ6vOWzwXJgoX/u7CqXylH9v
	 r9rJRPcw72S5UQVNFuVRZKA6xHE9DCi/yI2Syi7aYTaGq7sepAHBmyYhfPQ3Z8eOWhwAp
	 kmL5LZ9SSFNVYhdVPKSjFyWKcwp77LHoVyEIuvK2dcZ5unqMhEenh4/mn3KS00fDI2juP
	 Fgmxzp70iqaQZjYgZ+eQzGjxb1hy5Ybp8C348vLww/Lt1DL4d8z6qaYVN3ZAthfxXPQWA
	 6NHx9BSAYS6QLz/1kNSKmwulV6IpX6zSJ553H6D9kmpUlN3FupYMtFsYvjIYHi0aLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
	b=YOpegbceFnLje1ojuRQcNyQ2Mo3jUDbbQq5uYoP6Y0zvhCsMn43JDUs6lp/5NCAh/Kna
	 t4hkteLUJjevAlGrCgpRMQu1HQcWB5evltGGeoHyr6SP2qd/KxUoN08HOdfb655trhyOv
	 bMa/gE9Z6FJXbO/vgN3Xzh9VEfy4IdJ8M5+o13k9GgYWD8jnVmprqEMDVaWzEpdcYatK6
	 IkZIs8HWw40sgyq1ZqnMQHZE/Qe3QfnZufS4L4PutKdqVJmvKJhdQbW7lb9iQhW9bIB0v
	 k+cFUQGQsO0xu9OoihBG99xmCtO2h6hZzU/rv3L/YVcn8GrjQ3jQt5tD0k4T5sVj+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hFxZbaVB;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D8A606A322
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 02:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hFxZbaVB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so14626445e9.2
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 18:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796524944; x=1797129744; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
        b=hFxZbaVBpMp0vnmYRASlCimdgQuyCKhvD3keFpoYE0if+5Pj9fHD4jEPPFQ5g85tpJ
         ywjSYx1d/aZswm28E2kRXZyTWU2UrEX5lIeT4KMfWfzXwOO7094evJ1IXSvGmk9qmaw1
         hKHwHaQffJE+lPD+X35CAkKUBsIIlPRmh192Fh/YJyY/2FwJK18IqYK31hUWfZbB7Xgd
         ZSI64MHVGXvqrWjx20oXG1Yln0wctR9kY/brBEsfZSlF8oanE3fMOpGklOcO7o62fZZP
         VdbUtBW8Ehp7vFNGRe4eEpzegbhJH5sOwCcALpm3JFD7qy5+j23s/4wj8mcbgNDPnMU6
         vKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524944; x=1797129744;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
        b=N7IpharAXIdO0Bfw2zEgGrk/FnUqoGu+wqtu4/2eO0y2sxKNEaXwBa5SG3xeWh6KhU
         yEqRj0lOj7ir22Lk+msm+2F/kcR9yy7R15iYIIyLvHwwG7sXB0F1Tu8uhZM7j2gspgmz
         szXM/gsvjTsGhTLnx0XOtnfKxHNEWGxUWYRR2hF+xE6tpT/trHAZAYEj4Vy7C+SVA3oE
         1idzw2xjiy7TT79k55gbB1FXBqJYm0SFifab9wlNKNgiriEOCozNpd4/bakvjLc9C/9P
         npvE7LKQSgQr8ueatQzLCcZe7z6uqESSxuOuOI/K19K4vCOVoAy6QLCELMzKFcTZROhs
         4sHw==
X-Forwarded-Encrypted: i=1; AL+hErGpeQ4Ah9zSpZx5aPjUZzu02ADZ3O9hXY0J8SHFBoLHDEgrFsELGSlKTr5IL+rwSAwbdbQPcWsMSR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/y2uDwyagVLBNmqUn4Gp9pwP5J9C7cAo/CYRVAaNSxViRpDNc
	mKMbYZ1NTRr76hCzlGDfC0jf+eYcE5Uk+xheJNiGmj68IImk2Kqd/zJkXCBNwJBZTfw=
X-Gm-Gg: AZFdTZdgckJbSDgiFQtlyYcSM/CpdE/yNQNLDhuk0jQDhi1uu/fRfD/2kJXvqxtTZdM
	T5WZ2dD29bPBPV/hh/5qeCFYuLsUpkim4QqzQMj8F0xfXTfb7HBuz65M7Rz5FYwoTLjwV5djzzZ
	XWDLCXlj5DpXbvfKW5ZG0Cx/qfiSxVEb27lpSXeqnmqLbAt4DBMElciW0ovBplbbqobWw0tqKb8
	Pyt70yV1IpNuZ09mPep4X+KjermmpRM1PoL+M6vNlPORHy4KVR4WVxsvtG321nktRP3emDrX7hs
	olaNFjLXQlG82PUzYusTYzx8sQnR2ph0Nf0u9tMNrsXndU0gjGuCjxpS2+a3+OOlEufslL/oAdL
	W7iB1RceBqboap89+LTlLhuPcY3otmQrSW8dbH6VjhQgnJS9Z6takFAIe/Lp2RYwZ5ciMXwQrOu
	CYtoLg3QQSDyWQihcFRX0bzuHD0qFNriQABJGhXpkmktxLfE9F/jhEoJPpgW638X7HzUqHsFjb+
	aFFB7UIN1THT2lQxaihkdQD8ep8bJIzxQjgNn1Z7/DI+0J8ZP6hE8GHdb03la3cLwMdL4mh6F59
	bY5CiJ5EpMg4NMDm2zo+2E6Fllxftx3VXjUcRdqzdYUInTmUceG2K6kUoZs/6BLSqgT+R0yurg2
	jhDdF4sEdDxajK3iK1D+FgNdBdZpes4+BNq7vM3aFolaalHveJ3RTSJlfy73a6OFy6dpjNZ2zhR
	lCpMNiv5PfWlpswp2Mj9XettDZdenj
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id 5b1f17b1804b1-4bbeb8bcf78mr138852535e9.6.1796524943660;
        Sat, 05 Dec 2026 18:42:23 -0800 (PST)
Received: from [127.0.1.1] (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm72773515e9.1.2026.12.05.18.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:42:22 -0800 (PST)
From: Alexey Klimov <alexey.klimov@linaro.org>
Subject: [PATCH RFC 0/2] clk: introduce CLK_GET_RATE_RECALC_ANCESTORS flag
 for firmware-controlled clocks
Date: Sun, 06 Dec 2026 02:42:10 +0000
Message-Id: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3VQLU4P4xOSC3PjknOzi+NK84pLEnFTdRAtT4yTzVONEc8skJaD
 mgqLUtMwKsMHRSkFuzkqxtbUANDbML20AAAA=
X-Change-ID: 20261204-e850_acpm_clks_unstale-a853b7e3a79b
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>, 
 Thomas Turner <tturner@lineageos.org>, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 "Claude Opus 5.5" <noreply@anthropic.com>
X-Mailer: b4 0.14.3

On Exynos850 the ACPM clocks are registered as children of the CMU clocks,
because the ACPM firmware has no rate read call, and ->recalc_rate() is
currently implemented to return the parent rate.
The rate of the parent chain is changed behind the clock framework's back:
the ACPM firmware reprograms the PLL on a set_rate request,
Initially the problem was described here:
https://lore.kernel.org/linux-samsung-soc/DLAZXSNZK6QC.1VFAX37XCXBOV@linaro.org/
Then was discussed again after submitting acpm enablement patches for
exynos850.

This is an attempt to solve it by adding CLK_GET_RATE_RECALC_ANCESTORS
flag that forces rate updates up the tree.

CLK_GET_RATE_NOCACHE only recalculates the clock itself from the cached
rate of its parent, so clk_get_rate() on the ACPM clocks keeps returning
the boot rate, and clk_set_rate() can drop a request because of the stale
cached rate.

Downstream kernel implements the get_rate() meachanism by reading hw
registers of CMU block directly and then matching the values to the entry
in some table that contains PLL rate for such set of values. The current
thinking process is that caching the last rate requested from the firmware
in the driver is not an option, since the ACPM may not set the requested
rate and, it is also expected that for DVFS clocks the thermal hw block
can change the rate without a request to firmware (the latter needs a
bit of testing to confirm though).

First commit adds a CLK_GET_RATE_RECALC_ANCESTORS flag. For a clock with
that flag, the framework re-reads the rates of all its ancestors from the
root down when the rate is read or set. The subtree of the topmost ancestor
whose rate changed is recalculated, so that siblings stay consistent.
Existing CLK_GET_RATE_NOCACHE users are not meant to be affected.

Second commit uses the flag for the Exynos850 ACPM clocks.

Explicit clk_recalc_ancestors() call was considered instead of a flag but
seems there are no good places to call it. The TMU changes are asynchronous
and the consumers like cpufreq or devfreq are generic.

Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
---
Alexey Klimov (2):
      clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
      clk: samsung: acpm: recalculate parent chain rates on Exynos850

 drivers/clk/clk.c              |  82 ++++++++++++++--
 drivers/clk/clk_test.c         | 217 +++++++++++++++++++++++++++++++++++++++++
 drivers/clk/samsung/clk-acpm.c |   8 +-
 include/linux/clk-provider.h   |   5 +
 4 files changed, 304 insertions(+), 8 deletions(-)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-e850_acpm_clks_unstale-a853b7e3a79b

Best regards,
-- 
Alexey Klimov <alexey.klimov@linaro.org>


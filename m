Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683357;
	b=IRayjWgGKt201sXrCzDtxW3ZfHv6bMtC9K1/GsfAV5Wr5REdlznxMY8rsV4RqzcA3iee
	 PMlAfl1Erpgi/jQCK6k/g25wvlMzVpMrMtkWSqZodr7Kewkq2fU+JUYSpyNSxG43SHFun
	 nzzZ+esW7dOd6qEiemjLI/H10ecrRoagc+fSs4YfD783f37SK602C7Zo30XiYtqOILJOY
	 c932YaCIuDV2RWEkdYu5kg1GH1lkU++Wr8oQJne5ySEHEwyFS+LRk60qxYvxJWEDT5h/j
	 7LQLhm8ulfRmFiIJzdR2f/Gc2P04ka9+RzYvRrU8rjBOcR7D9++lnGfiny9KgyTFf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
	b=Ud4onR33ZRBK4fwwnWVX7ryiYj/v06vwALc1r1gAgBdZM1D2AdmGfyUzn/9YiuONTqoT
	 qLQsFvZw1aapDCj5cbUAnlilZ6xzAWfCJoYgcsRFWBiHc6vJPTgwR491r1V8M/ffz97Mn
	 Wb0XlUAr2hHOesm5g7OYewnYKMudowuVKX3vI58BrubI/q91Q1WKjNzHTwK3wxjnsTBOX
	 k2iASdRTczrHPNojFJ7NrM3Hyc90e0bGmTYAbjmjgI1fUixzKtWaXhxEh25dP/ZWjvmrb
	 jdBGZu+PiUVY/Woxmo2nh2W6/xmrg8h73vsln0ihZBJ/UwPvAZE6FDPJfVr6Gi9WIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CAD606A683
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56081eabd66so97009771cf.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683356; x=1799288156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=O7T03W6bU8DRZ3ZrJhyv+cQdObwgskj/JEUKWiTZvFUMnYG09jd/yXAnieJwTl+7sp
         KqLhuRuzj/0UFKVEZJ32WlZfNiLUpe8wrdByvt4XI+z6BEhXH9u+HZqVClifQwKrT5eA
         t8c9UnwV7H3Xphw2iRlAjb4Asa90bc8tgjom37JsR+tp2/TwEr4Cx6MSgWKHC4sZwVWb
         4jWtcD4gPxTXep2c967iaAR+4l1U8mqJUuMDBAotaevutvPRke/UtRAWbOWhln56HQYT
         TWJlwc4n23lxLbJMl8dbw9hCuJB7MApaCUwpAv3CDW2Mi6tue9I3AMk4cJg+dGa6deFU
         NGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683356; x=1799288156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=27aOzwzBmRR4msMGayGQjCPk8zyKTmuS7NQquKGuJR+XD5AVay61eS1olMcUS8WLbt
         7wM1keb9tv+4Ipdgdy6oRZmSc38d2pxTmdB+QBpR4rLLKs7YRLUP8gBnZKRM22rlhBMY
         Xevovnpz50HRCSYvaOlQl2Ke69V0zfP7j31lCrpON0vvOHlB/TjIMBvERyHbK0iLIQY9
         vpuuGHZs7qis7AY9D56YHBwxqZ1vCZM3xEZic8OHF5JuDovM5kLw3soBVQT7SFiZs4LI
         gl1sXIMCS6hFNwmAG87wo7zTrx/4hxRn13SAll0T+TuDB8zbgjCSPRUyAq8i9LRGWxMF
         BXcw==
X-Forwarded-Encrypted: i=1; AL+hErFv+yc/PcJE1NhyFGpygKc46I49YAP6TcEubgDoB4Sziard3M7kmg/ocgIFuE+3h8Bereyr8E2oyaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0x7D7YKvYDBZjiHMNBWUDX8ym0RRuL7tiHXBjyBRSB539BI1l
	PNdkhngpQb7o1KiHVit4bYNfde5DDYry/18t6+zAvR8KgldmHQ1UugIZ
X-Gm-Gg: AZFdTZdjDtwrSec9I+aWDhOlbkQSTGTAJlXVGZYcqWK+cs9zZBTM3qjFco/YEoMDQdl
	K3SGldBxm0ZgKz6CJzxJizJCW7tgZ4/qJ33xbfi5tKNT4ZzAJn7gU3RjGJP/SyoGygwJDXLgG7p
	PL7wOTkOJEuQY/aYO4M5dl54/yCrnkq2M7bdxxIWoQb9R+GTV9AefvFJXwpCl9hl6IrMQp/cmkF
	X9Cn8TCp2WFhSisbFMfVCgWW1IR3oZPXPcLgyzFaSvl92Gjq9TxPWFReTxacOZX9ZnvsrGmo7og
	muDLFIMmKA9bCbpZU6shxqqwLZs5IlNAq+q+zl28rQm5AnlM6QYVA/YvSPxiX+E1brLb4azX7Kj
	/mRa0HNuFfkGTz+Xo7BZp+zlUjSJMWYexn50F9iXYysTRbJmo0STDFFqGA2AdFbPdPv19vENXqA
	I/4W4FO22FA5jOT3uXZqheWKVd/ERagsdlg3ifCIrHlJ0/scljjs3p/bzNCZ6Vl/nsG+V6PfqMZ
	znvu0pi8/aMjK1a1BTGrwXs00CKTgvRTob5gJ4fUc3eIcVMoRyML0KbZVKAKvRVcczt92H8+36r
	FR0/UvFMoZX3qdOT0CiI93x0SbQw70UOIy4FjCqTm0WzHR0BObWzCOg2muyEoMtTd6RKWKzkGA1
	SnwC9oxDJvFwmqvfE/DUaT1/VzmKHrbonQNVlE1X4QKDALQfgpbm/J5f2QsRZ
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr512128451cf.1.1798683356583;
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] power: sequencing: Add the Samsung Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:46 -0500
Message-ID: <20261231021553.365721-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds a power sequencing driver for the Samsung Exynos Modems
5300 and 5400, which are PCIe devices in phones with Google Tensor SoCs.
It turns the modem on before the PCIe link is trained and provides its
two resets.

It builds on its own. The clock buffer of the modem is on the SPMI bus
from [1].

Testing: Pixel 8 with a Modem 5300 and Pixel 9 Pro XL with a Modem 5400,
on Linux 7.4.

[1] https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Trijal Saha (4):
  dt-bindings: clock: Describe the Samsung S5910 clock buffer
  dt-bindings: power: Describe the Exynos modem PMU
  power: sequencing: Add support for the Exynos Modems 5300 and 5400
  MAINTAINERS: Add an entry for the Exynos modem power sequencing driver

 .../bindings/clock/samsung,s5910.yaml         |  45 ++
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++
 MAINTAINERS                                   |  10 +
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176658;
	b=vpaZK6rbEBwfNq2tDAWud62jvEybCkM+gbWe1mzdqGqctkL51VeDPT6iY28ipb2dezfA
	 pWRwZ+H/jSrd7ck08gtkzvZa9JOn9VTS1yZknEsQUOTMx0uJ62YgRuTl3p6tzzgqUQCxT
	 0Uscr5xfEtCAmUDGxD3agPEDAwAsMQa2NHWVpSOSzmcXS6Efd1Xr6lS5R9Yw77TYKW87Y
	 G/evb9HurZcfyiuVzpWN8r5mCZn9P+pPaxPTHz8J6MqYlHNNN/hxFrFJErRXLQx4GVxo1
	 L5LdzKW6oC5M3icsoOIMs0fqQYkSKy+sKfTRrosZzN5qDJtf7Uy/TYiK7g18/ttccOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
	b=3AyFiD4YyQVrLMVIxCSGlNbq3Srr7Nkb3Wup1HzxPLyT1kVZO5gAKFj8EZaZMT11Zrkx
	 TfWFYdozGok+TXyYMB58lUEYYOaVfcjVJkv3tBJ2TAHro9KwokU2QltOJhook1D1hlem9
	 ncbh4lbuvpikHdbJxpeyRszTVPTB9JfnWzfrktwgICfEIM2Z+wseF8F+WBqcs0N1NDyW0
	 q/e5Lm8PXEudyw+Eh/fsTJPob6u0kIiNSGas1Y3O/q+X1P71DAFLcXN0KP2ZaDr6vHLxr
	 P5Ju7zTFjQIuAQcw3ygsjisCKwvaqVC/ubsjR0RnJH+tes3Cmk6gyp9kWOawp2V7V5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57506606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57506606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e9316550d7so570650b3a.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 07:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176658; x=1797781458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=jtl0Tzjuskcz1NPP54dbOt9nmZakxRNEy5bH3IMTkJwv6hWHa7TbBxLu439iNiVVNr
         a5ABASgIeICBzbMUGSryxbaVbbtLzN32iHoZKy2vKM/ByCIaHEwhhAynGukjlGB/q7WU
         xTlqU3gYTJfOv3EGvozPb89g699Og+askQ7uCGNeuDGiBQ9LreTg1rwruwT+ITtN5bjh
         PODa7ctFu+wcXcV1IkGV8KePILuYKT51rfKcLJJi4274xg+AsloQcYbHx+fyuRx0qNse
         OwkUz9WDZ44a/ykYeyJuHLcDCro8RNeJBiA9H0ANU/leyjKYMnRzDL3WVYv747bQSUrR
         7b/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176658; x=1797781458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=PHpeyh9NVk1IffImoqTqUj0hhc1ZzCJiVO49pmqk/+eqBcI0/vzgoWk+iSgcEalFOu
         ntBDpXTOccHyg9LhlPrKX+R77dnofYUtTVfDmV0MLkYlRNsClZVN9MKvGWwx07MEbhOg
         fvdc6PrdE1qsf0Z4y4CzJ4aKk95kF8XQd2R4SZqXlw6OYEkS9SCKN9RC+iuJ47ld2coi
         nW5lXFI0A7amIltbAMY6eaIUw1I+15h1DK4gxNJLeSF5BJ/4xAQvAswXdScC+trb6kyf
         u4mYofVWFS4Ha6lm90Y8dwVy9sZ99wDMaidjs7Bo+t3oOeKFrmJvGxwfghHvpJnKumc7
         HmGw==
X-Gm-Message-State: AB4q+uGrJtrFiFnbGJE3OQ8rIJ+nnTN96DYwdJd7lpcQ9E1BqXlGW44G
	53XMHnBUf8s0tsuqpvAYqIjWAVasior4f/BDz+/64h/VSdVCoiQ+HgaA
X-Gm-Gg: AZFdTZfbJlFTl2pe4BbQpMAnNy1ftQiiDrW9cUYcQsCtF0aJjBcug/msNNqEk4NBjrC
	9s8lcxQOWDeaqCnbvBJJ0iiH+58SG2UotFVGAQS+My8msM8oraMOgO13XL+OosYMkBNbfd+CCxw
	t91wJ5hM0FwhBJZFn5OERTBbLCJV0zR3jorag4uEdku+34fVgmh8FX9Cri90t1ICpaEtQBHHLBm
	XoddEVR3a4T499982JBU8gF7k2f/BIfqx12nxCH3kLIn8MIdDFqkRTOgY29M5NBAgE3OTPm5OHQ
	8QeKR00ryoN0m7boc+bEqYgktcNeelC1h+6492C6hIJRyqG6mGmDUYaIqX8kHpz4TCLzho1oyzo
	8Hu44KxKU886/hfuICs4EUmMDR0dMzVwcEfuI3BZgSL/O6w6xL3AwzimCwnwYdJlWlgt4ASxOHw
	ki8+C2I/v2fgG/vWdXlk7b7D33KJZ0r4q13rfio/xclpY6y6Dsc6z4brn3rrhw/Ig4hCjJztuDa
	6EacBxbwev2uM3PP2VbaFvGC3RLfVefb+lh77yl1rTGSL5jAFYDjed0VL9uNBMQPO0Z2MzcmxdP
	YCH7o/T2DdCYBbOrbML9sAxTcHM90RwxXVz2Jb/fb2Xc6b34WFu2JYObXjsjoX40gk2TzrUfX6v
	UXFkL0i2xO7SZIyo9ew0h+648hZAfkoyr8GTJxnV5bVXMW6SXQJWzb++B9N7FxiNxAFR7bz0y3d
	LCe2i7xUastWbItbXEcV8eeJINmTO0WtrJK/KYq/gJoziteZvV9LPiA7RJbqZi2FEQQEs=
X-Received: by 2002:a05:6a00:278d:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8e9ea7c256fmr2265943b3a.32.1797176657628;
        Sun, 13 Dec 2026 07:44:17 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:16 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
Date: Sun, 13 Dec 2026 07:44:12 -0800
Message-ID: <20261213154414.98684-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes two issues preventing PLL_A from locking during
Tegra114 clock initialization on systems where firmware does not
pre-configure the audio clock tree (such as the Microsoft Surface 2).

Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
satisfy the 564480000 Hz target already requested by init_table.

Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
configuring PLL_A so PLL_A does not depend on bootloader state for its
reference clock.

Both patches were tested together on a Microsoft Surface 2 (Tegra114),
where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.

Siddharth Chintamaneni (2):
  clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
  clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A

 drivers/clk/tegra/clk-tegra114.c | 3 +++
 1 file changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.50.1 (Apple Git-155)

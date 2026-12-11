Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997523;
	b=wv0Ol1sIZ7yH/feY9PHCNrFuGoTyhE3KP5AYSjO/+6wu9tFvrlpS/fTR58PMPzGWU1y5
	 klC7cgwhz1CDTLvscN5SK4KQEt4RM0/+JZDbNAy1ufj9LkD4wJtIO8U/dTpCImTZEyj1O
	 yowqzrcQ46KJLnmzZyqOxF3J3mwKsS8C+ifDbupkUJXAxaGeLXT2zSKRTur8zJp+VTrkw
	 2VXU9nSB1XraKj74IPmhKqR5M1o4tj57mqXz8U/QiUXVewg07QjUx6wwonmFoCuw64Fl0
	 BvLYCBnnnpG1Sp78+hd9J5d5YhQr6sJo0YHmAibn9YNI86QLAx8zm3urTwY/dKM6abw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
	b=rcOZP8bjKd0Z0vGg4btHVulu7FQyvoeeipN9c1vxmfPh7guSY0XpCef7h5O/8lLvEiH+
	 w1rhdw68JAxK9yPyd1A83x4JclxV2UhZGnvDWiGccfj5kSgECt8+OQZj2UMxHo1R/H5gy
	 ff3ci4AUWtL25lvdvnVTBMd7b+WmJCWfycUJeueoTmG9szQI0w7qRJZPCwvqhSKFRCOKM
	 fLDwbkqUztRlJx89YCgbq7mw5svCu3tvCG6fpH94+TE1d6V2xomVquu6cvByRDmE5hh1P
	 NI3S+nb7UZ0nF4H4cDlj+fz5T0N5UgaqtG7t9z6hd0f54rVcILF8Uu8y7pwlGdv6sFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPxw0MNE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C75606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPxw0MNE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8363185e9.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997521; x=1797602321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=hPxw0MNENxokmhkL8JSUVXcdb6EgYBw2ZI+JrzKAQnoXskD5g6/SkNw5QuX5ODKVtv
         tXaVPyfDFhcDbfCVK7GRql5CJ++pmdlraLso/SEJRewo6cHwKOqQN0p0XpjqzKkiTV+a
         PogNRCHKEhSuFxDwGLv7akdsN/Kn0ak+W7lTXgRJsR4eTNV26yO9KoDWmMTkXciBcAQQ
         rd7/NuX9+UOgTZ4dFiaNZcjv3Vhv2eQx9AbySJUhzpru+Ym8Y19CEoSqiD2MUUzlGq3P
         a8omx+K1NCdE09vSd//R3zJQJQ4x1DRpPP9fr+xRuiHhZmdroDhPYI0GdoBpcRKaA30G
         clNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997521; x=1797602321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnpPGhgu656aV0+VSDeBLpSZYVOIamiIKqO7XiWGx3M=;
        b=ekAD4oe0mlP9iqZJQNbmErxHXJ4ijcslr3IZnZ0Ck/Oe//fzWwqTunoAxN+Zy74HTj
         VafuZWntleyVt1awjddSg86sZTJ9S4Nd/vI34LX7It0G6Zg4zV6wobtEJta8+xkjNFI9
         NGXf9WH04SAKsl3U7YoXF216/iur299pYkAWZozXNXNicvNkIrNfZumyDNM+0KLx5KI+
         BnaYEOXth7Nx+W7HzuJWigSQHFNlfwn3GqtnvBNs1O+JQ0SSi+22mnvq82c15+QdqcTh
         CHzjMU/XSL696zgD9mwbKAIeaOygOtOGA9wycV1iygjuKgKL/+kjn6459SnqlN3xRy+6
         stQg==
X-Forwarded-Encrypted: i=1; AL+hErGR7cOnEy6HrOT/qbRLhYZ3zAuCswdHIGeFN11OYZE6iZSXOtesrmNZOTWuu4+bCuJ77aHZlfv9IRc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8apaVpt2NFrZLnL0IyPJ7H1GC6rim4KNnmc0kNijNxjhO5cFnk
	hkI3doT3iuNoHGrxOnDxnvdOiN70Ckl0R/GyDfaGl8SSqYMeLEIaWCZs
X-Gm-Gg: AZFdTZcfbckEmkUqc739JAHDs6MyJLIcTHM/kNcGzjSTQQj4yC/2KTyMDJTY7L1Uk+T
	RHp9NAO+1PK2DH/Vb/AYtGs2XTYLncn+B827vp/9pe1L8oDLlweZd20rwsYeq24/q6jzhgFlMCC
	FnzyIgZZNQ8y6cdu70w956Dz1IfAxF1IbbLMCIgzrZzO0tXjstYoZzb901KElP8CjZ2ZhCTGd63
	LWjU+oqAebr6Xn4yeSrDppXati6X/H0xWkKo1jecS8tzlsjwFi75El4yynhGaut9rH5ltOLoBiU
	F6oyuHIF6yoM38VKdSv40CifvHCp/T2wl7CFDuZpNPExJ6r35kt0odBCW3qldAOIYoMJnN+w6H+
	GKgxQIZpToVojxFXo07bdpkdDdidgw7i0xlzTxu4OebaqFR2jn++eb9GLCCAD8FoqsrNIOP3gLP
	6JsBkGSsqLQLlDB1nhpAo3LZGp3fAw0xvO590B3G3Q4M6awLujGzBBcyffx+uYRorr3BirRxhN3
	0KY+PQNLvBaHwsMQop+/WyS73k7lS8UMn863nPEi1pvFQGtHv7J1zjX8i3FQEUeQvQ5UllT9Bfi
	suiu72ka9n8mXGAERtNYpBo4cvxCmlx1F6bRSJRS3XxjQIRadf0=
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc27a471d7mr57704995e9.24.1796997520886;
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 14:58:28 +0100
Message-ID: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This is v3 of Daniel's "Sigmastar DT warnings fixing" series. v2 has
been idle since January, so I am reposting it with the review
addressed. I am working on the mainline support of the SigmaStar
SSD202D boards, like the Industio Purple Pi R1.

Patches 1-8 are Daniel's v2:
- Patch 1 changed. Its message now says why #clock-cells is 0 and what
  the change breaks, and its example builds again.
- Patches 2-8 are unchanged apart from the subject prefix. They already
  addressed the remarks on v1 (regulator node names, LED trigger).
- Patch 3 renames the BreadBee LEDs in sysfs: "red" and "yellow" become
  "led-red" and "led-yellow", as the LEDs have no label.

Patch 9 is new: it enables the MStar/SigmaStar Armv7 SoCs in
multi_v7_defconfig. It does not depend on patches 1-8 and can go in a
defconfig branch on its own.

Suggested merge path: patch 1 through the clk or DT tree, patches 2-8
through the MStar DT branch, patch 9 through the defconfig branch.

With this series, dtbs_check on the sigmastar dtbs reports one warning:

  serial@221000 (ns16550a): reg-shift: 3 is not one of [0, 1, 2]

The value is right: the UART registers are 8 bytes apart. The limit
comes from reg.yaml in dt-schema, which allows 0, 1 and 2 only. Cavium
Octeon needs 3 too. I sent a dt-schema change to allow it:
https://github.com/devicetree-org/dt-schema/pull/217

With W=1, dtc also warns that /soc has ranges but no unit name. That
warning was there before this series.

Tested on the Purple Pi R1 with the IDO-SBC2D06-V1B dtb:
multi_v7_defconfig with this series boots to a shell. The console, both
CPUs, RTC, watchdog, GPIO LED, cpufreq and reboot work.
Patches 2-4 change BreadBee files only: they were checked with
dtbs_check, not on hardware.

Changes in v3:
- 1/9: explain why #clock-cells is 0 and what the change breaks
  [Krzysztof Kozlowski]
- 1/9: keep the include that the example needs [Rob Herring]
- 1/9: add a Fixes: tag, use the "dt-bindings: clock:" subject prefix
- 2-8/9: use the "ARM: dts: sigmastar:" subject prefix, add my
  Signed-off-by
- 9/9: new patch

Supersedes v2: https://lore.kernel.org/r/20260101034306.1233091-1-daniel@0x0f.com/

Angelo Compagnucci (1):
  ARM: multi_v7_defconfig: Enable MStar/SigmaStar Armv7 SoCs

Daniel Palmer (8):
  dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
  ARM: dts: sigmastar: breadbee: Correct regulator names
  ARM: dts: sigmastar: breadbee: Correct LED names
  ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to
    "cpu"
  ARM: dts: sigmastar: infinity: Correct opp table name
  ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
  ARM: dts: sigmastar: v7: Move the reboot node
  ARM: dts: sigmastar: v7: Add sizes and ranges to sram

 .../bindings/clock/mstar,msc313-cpupll.yaml     |  4 ++--
 .../mstar-infinity-breadbee-common.dtsi         | 12 ++++++------
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi |  2 +-
 .../dts/sigmastar/mstar-infinity2m-ssd202d.dtsi |  2 +-
 arch/arm/boot/dts/sigmastar/mstar-v7.dtsi       | 17 ++++++++++-------
 arch/arm/configs/multi_v7_defconfig             |  2 ++
 6 files changed, 22 insertions(+), 17 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0


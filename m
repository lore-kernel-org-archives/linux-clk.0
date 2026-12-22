Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938936;
	b=hfY/NclrXhiSNBPHPz0HsMUe+ZKE0TwdmUSSoy2b85pmxjwAGY/YuKhWV47RtNh9AQr4
	 mi8/LssXE+bcvZSOnk7ot1wHEVQlm7TuBIHpLFYqClqOp7axHQ+YxsEN0roEigM3soZRG
	 iyjsQ1G1aPyTrLpz/3CDSvE7AqdQXUMsMncioT9Z0dW++KS0Gv5Qq9d8FJ2pfZfj0ksuy
	 pqHlpw/o0i4WvfXpcfNd3vcK6+69/suXNlUcmwEfXuYis8f7CPLvMZ+W9hnQj5m3uAIpV
	 u3giS2b2qxgwT5HsprnZww5fP7SnC9ltLbWqhCPBP+8Ugs+61JSY7qMDRtWo511tGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
	b=GymTqhVvcLqQYoIU6FX20Wo7y5GmlVwpXEGjeH/W+P1hJIim+AwoVLqH9AlPjMkQ0++9
	 VwR4PA95sMEU7WhQs8Hy5CEgVwM2Vz3jl2UgKJjEl2xtQ75EzAxHB0dsPgLkazcVQzGFo
	 DTEeyoTUbUcABLWdyKxWW0X1FsiLBitCyG/Dn3EXT+vcvWbBDpf406ZST6jB4StH1w1VQ
	 P1eG/g6mMxh+Uq5hCDnz3mUVGpFaQOHmhRnqHxUqw8oHrK7G50NMN/b0beyzDIZHbV26Y
	 u7H0XIodYqh70bu0ixgOA8V4hB4GNAbfnxyF3cQ5zrIuRespjK1MvIb4oawZwKajL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E218D606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 11:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E218D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so394263f8f.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=wvS3NyZCDL5RFd6yiF3Y5yhTaRUCNU1/EeW6rg+r263F1fVS6SwGgVk60A/82KUn09
         Sg4mmJ7Kp1vAqqrJOZ7+s7xkxVeNmX/RuDzbUDu52Bd2RoaPjx8IV9YaIvGaxvOlFcPj
         4fIhxbwVhpG5XZknZLgpv3GQGg5fIl4eyayuXRNuvb3P6CTRQ6LAtOUG0JOCKZGo9z1S
         qjJK6k2qC+2eJv0/6giUDF6/0+6jbj46BOGUjv2jd1O/+QaeDovTIniccIZ8OH7wpOli
         vwmM4r5HhULqe0PtRwOlGiHEXbcwA0NcDCXO3rm4M8APuYpjnGL4RcPgu0pNdhpFadJR
         CEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=jKGjnMD7cMNDX6Cx7V4bY+eKvaj2q8Jyt3Rv7qUnlBBOkHJYegqLXrqhDhB6RnZORC
         eFOIWLqsGIM7MuSGriKi1g4MiYOmANyHOkcXICM6RrTmpfY/20eh1ZBcgtM1s3qM28/F
         y+98O2oODMOd+wamXjwvKxBCGmL5vCEwlXpmYX9HO4WT1RnFNWCkzVTnOKQfZ1GQN726
         KhFQ1k0uGHD1oZZfPuacdOGH8KeADfnr/ci/8pIeJ/8udLqM//tN90rHP9FyWa4Rcf2S
         bzsOTyH3GQc93Lx85O7KiObbGgeUzj4LW8WNBDf5/HdcRdJmrb5ax6b5u9B1lNKekPHy
         nmEg==
X-Forwarded-Encrypted: i=1; AL+hErFQ6MMWGemj9TkrAOwAUNwaF9B8XndG330Ui+/CXlicmcDpXes4u1zv/JldSHR7gzxXbSaCFc5fjYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkBvthzZQlxJ4pbYxgatxpiB4h7Vj6v9V/jaP/JDZ5N+RMFoui
	N/g7K6JYiyWwMVu7YpHzQChaQGw6RS6SmQ1ZDlyeRfcEqFlj2KE1vr/6
X-Gm-Gg: AZFdTZfkuvPcZEGS8cQbE34EXr8YpvIYNvUZ3UWgjcxZC+O3f1RbAmARWaw4WxNzh9X
	BAPoXnotJFgZi9dyP1Z2R+f9iRTrMxmHER3GXN5qlNTudklmnGEVnu7JAyJHxzOxKKlkLVsJn0j
	vJtWxumtbyUkenmIKWZ2g6MneheBKhZDdBgLdM54dAju1SYH3yd5suuxAmQY8JVkL8X929pZKyz
	TpHjf4AIrO/M7N3CEllnAJx2aIhIVIYz6z1BpdnVnu9Hw8Pz4yKkx8g/9lVL9+B6heTZ0yJFHYN
	wIyGw18Isfqg/TcFcgZuCuYlHqVa6ZAONkYnjj3LHvyMNs3g5CcZstMo9OPrbIvwqxOxJt6cr4a
	ZYHEWhfaBKHfXQFkCNKKi1eOqBuv2r3XaVi8Qj6Mkn4xaiTZ/IG15jrHBhkIT+AJidKD/Kd8TVg
	4tb+pOa2FeGUOGnqq5HiDpvZjr5lbyKzJsyol5S2vJOp+Pu0W+5AFlvMnNYAsx7w+yZGzoNYaOO
	UF2hGBoz0TXJ8CrjRbUlNSfT3y88u6KjlMkP81KCS/ibfX9S5GhgFU2UfdKyApvQOnEVLIMcMDD
	1AU+wcCWhmKp1ZgfAlf1CN/VdtJSKXR0bnph2IzJoV0iCcYGOjANcdEZh4BRF4Vzl/LtxhDbklH
	BC1OPFL5fFlN14BdXo5X/HeR2cnmQm/onzOw=
X-Received: by 2002:adf:e00c:0:10b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4effb7b5564mr2328570f8f.5.1797938932819;
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/6] Add xSPI support for Renesas RZ/G3L
Date: Tue, 22 Dec 2026 11:28:50 +0000
Message-Id: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAPJeKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Yrigsz4oqp04xzdNEOTVMNUoyTDVHMDJaCGgqLUtMwKsGHRsbW
 1APdNtmBcAAAA
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1496;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=JcUdOX59YWvWqodxCR7FQ1IY3dd32gh98M2MSy60BYo=;
 b=GfUZeYwrP1JMkNGRnjL8rwjzpQW6BC74CRFvY9itPFeX1tP+dTzSv9nYgWYKtutbVcGqhJBa6
 F30uuGPypAZDPEFnMOjpjj11V7o0pIuDJ5F5YER4Q7xaadww+6USA5A
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds support for the xSPI controller on the Renesas RZ/G3L
SoC and enables the SPI NOR flash on the RZ/G3L SMARC SoM.

The xSPI IP is the same as on RZ/G3E, apart from its interrupts being
level-triggered, so RZ/G3E is used as the fallback compatible and no
memory driver change is needed. Clock and pin control support is
specific to RZ/G3L: the xSPI pins have their own I/O voltage (XSPI_POC)
and output enable (XSPI_OEN) registers.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (6):
      dt-bindings: memory: renesas,rzg3e-xspi: Document RZ/G3L support
      clk: renesas: r9a08g046: Add XSPI clocks and resets
      pinctrl: renesas: rzg2l: Add XSPI POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Add XSPI output enable control for RZ/G3L
      arm64: dts: renesas: r9a08g046: Add XSPI node
      arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI flash

 .../memory-controllers/renesas,rzg3e-xspi.yaml     |  87 ++++++-----
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  22 +++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  50 +++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  39 +++++
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 164 ++++++++++++++++++++-
 5 files changed, 322 insertions(+), 40 deletions(-)
---
base-commit: bdbc0fc2b9e25ec827737a8a44bc2cc6091ee0fc
change-id: 20261222-xspi_rzg3l-f14e1e2b1e70

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>


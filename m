Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676133;
	b=3tRjZyWpBmrnfsLWESqbWrFCbdtQRveNMgyyLrmtgPTrFyjp7ovEvrQoVSIDbIsrhxK3
	 7HnvAYVgIwqDgG8hh1mywiW4tYvXfYIF4EpYPRQCxXH6rkA+9FO2Emr2w8S5VpcXWxWEI
	 zy4NnRF1UJ05b7iPwAQmh+HALs5hW7Q5kEVULV815bisyoBQT53hHlKrtDVJy++3RDNBC
	 1b3gNaV+pHtdDYkk7epPwG+dW0Vdrg0r6YVhiDfZPXot7wtkyP0bfTPkyL4izntEu1IX9
	 if73ufnp19tgphN7vi9cBXSUJEK/vtU6Ht9YArJveKWDemv9UUgwl8WfVxDly56xpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
	b=CpJW5f9YJ6uy23amKCCmm7zmmI33gbxemqqypbW7mkd7SbR9Ppf3MVOkPmRXKQRRJEPJ
	 C4IT6D1Eh68hZ3TSpnEXOxRcfmpHP+XDrbsxGqv0RABywvNWCEWrV6clwPzRa++0noAIh
	 yJwwOD/QuuYf61nYPMK7OfVU+OJw0Rfgk8GXTmQil3O7qhHJI3CgWfm1BNcxSIEvKXxe4
	 0MZUzr9vwnxO+cwaJf7OFGMDwK+RQs9G4Q4qHerK1NIppj/4kDzZePAbebtIO1FM2ooG6
	 NvYklBNqwcH2H0g9xPDdzI7BWEMKkmLRP99CLhBnjJBev/10nbHH3EFLM0hU+se26kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6877606A6AD
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 20:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6877606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so23717965ad.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676132; x=1797280932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=uM1YkfoEgsWchix+JK7v6xqcBufTK2/+HwmVtzd3YdUtToTru8jK4/l+5ZpohWeRsg
         SLB/wlsJkBUR94NR1e9T0MKGHZG7ZkqjBFJTMuq1G1CPuIfwadF5siCebwVwoE9gAx0V
         opyahmVGX0yFsxD/ezvV9F0R9wrlrpU6acM6spghYcK7QNtmponuHtzvEcZyfEAYMq1I
         lx/UM/xx5VL+EkrrOkbPcumrh0pvWsgiqAUb4SzUKgUOa2YBPDk8Av3A2lOrl4zblpA4
         2iiG2zBhfIJN9fzCID9eAea1zVHu+tp0cBK1G378PNn8QZseyP9fEI/6WSdUkZ8PGHUW
         cr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676132; x=1797280932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=srzELpSPyfX48kbE4AFIxnxMYMoSliwX139OtQ2c44/JeREp4XmKaMNGsaMKu8xQmn
         rXKOlGmwBNMOPhWiLFfJ8R9rqX6649gLdUSvtuG/l181cBx/RkN8P0c3N6jipKhp31mP
         RpkesByg6K7YJmNbPch04wp0h61WnY4qPFWp5m9sS0gE9jmtS//JxCAxoAwZg9cevIsa
         b6zhhs66aYmvmADFd/1iPTohhLSbm1xwAaqrph92/fCCwdmWYjVwi3i2ffQf+6CXboX7
         wDuXmUK8rxqhxPJ7wacTj/IBcyXqWRMjDQD2woLj/kGtRzx30/q62xpYBpS28GKGNqiB
         TpBA==
X-Forwarded-Encrypted: i=1; AL+hErFmKhva7u3VfDxoTDhunxIYWDLNlaQtfRM9/PUmmvxUvyBtvqrLc/Fb3bi3TsbQR78jny7BHfAQl/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhv57vFS4HwWZWn6Mg+WoDze26K8P8PlSKqbtpPAgi1rlTWHkT
	ioqsENDlplenTDiIkIkAgoBy9iaE/jklAftQ8H7XeEuSsulmRmuY+LHG
X-Gm-Gg: AZFdTZdbK23LpaeE+BpqavUdW7oAWJWtnGU2tHyRCo13h6Vv+rOrQBWIr5vjK43aibA
	PY2QGkBOPDLd+VMERxAHv7khCvqyCOADt8R9PZ9+lEAKO1bl30nQC3i+CyALeM09aohif8WOd8O
	3MfDEBme8X50i+jgbzYND+lEEAIzcBqn0m4xqzsCTsZvwQAgbqCgmPMcFhxgs+sE9uOSfRGDuJz
	Re/6aHgY4t9ttOEElZSb8SManh+7CPXI09h5q6vkxR9rkD4VVxFNtbRR7BY+fDIfb7jP7T1XA3I
	iW8Q+CUR0bXTfs83ZIg2D6bY3av5TIHbY9HVZR9si0GtpQYUa/tvdn1p8A9O/GPwtbP90lvvRaY
	i15g2j6MbDODuRrW49+s2nWv86dWHVrsTGY9F5arVmWKmXSWbc+5cMgQVxsVyryVNizdYhrra3L
	7M/GjSp6JHVpkxUfuY39rfnzx52gLWilJjTi0FSaVEW9Er0PJfmXxlKVLUehSgexz9s0FfhUKzy
	0Ve2aMp1EzH6Gp8fcyeIXirca+QnUNE65S+EpWJXvefUKTKB/WMUof4OYso00fmHm2csq2871zM
	9XgeV9RnQBpev8HjVCqdqRxd7E07/Y2V8tEdGR6Zp1EItQYezUmx/MTKuwoLRFc3iFjGJ2dhdzb
	l3F20uXKoZRb7IuiXxoDg8S/5A1EKCLNRxWoEYm3VhfOR6ZCKbcjWJdwFWiWvkKiPihiMBsNWlR
	9drw==
X-Received: by 2002:a17:902:ef01:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f1ba275078mr117415085ad.62.1796676132043;
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Nicolas Thibert <nithibert@gmail.com>
Subject: [PATCH v5 0/7] clk: add a driver for the ath79 PLL controller
Date: Mon,  7 Dec 2026 12:42:00 -0800
Message-ID: <20261207204207.55818-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
clock before the driver core is up. This series replaces it with a new
driver in drivers/clk.

Only the reference and CPU clocks are registered early, with
CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
plat_time_init(). A platform driver bound to the same node registers the
DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provider
returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.

Patches 1 and 2 move the two remaining non-clock duties out of the arch
clock code, so that it only uses its own registers and the clk API: the
QCA956x timer interrupt workaround, and the reference clock that is
read from the bootstrap pins when the device tree has no rate. Patches 3
and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, and
patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
driver, and patch 7 removes the old code.

Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
of the old code. The serial console, both GMACs, the PCIe PLL with a
QCA9880 behind it, and the WMAC all work, and no devices are left
deferred. The debugfs clk_summary, consumers included, is the same as
with v2, and stays the same when the clock-frequency of the reference
clock node is removed. These results are from v3; v4 only changes the
QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
use. The other SoCs are
not tested on hardware. For each SoC the rate calculation was compiled
in userspace together with the old code and fed 2 million random
register sets. The results are identical, except where the old code
overflowed 32 bits with register values that no real setup uses, and on
QCA956x, where v4 fixes the upper fractional part of the PLLs.

The series is based on next-20261207, which has commit ee9a78f4e103
("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
7 removes, so patch 6 carries it over to the new driver.

Changes in v5:
- Rebase on next-20261207.
- Use the mean of the dithered QCA953x CPU PLL fraction in the new
  driver, as commit ee9a78f4e103 now does in the arch code. Not tested
  on QCA953x hardware.

v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com/

Changes in v4:
- Fix the upper fractional part of the QCA956x PLLs, which the old
  code computed as (hfrac >> 13), always 0, and follow the formula in
  the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
  differ from the old code on QCA956x (review feedback). This part tested on
  Archer C7 v4.

v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gmail.com/

Changes in v3:
- Register the reference clock read from the bootstrap pins as the
  provider of the reference clock node instead of with clkdev, so that
  its other consumers, such as the AR933x UART, find it and fw_devlink
  doesn't hold the platform driver back when the device tree has no
  rate. Drop the clk_get_sys() fallbacks (review feedback).
- Wait for the PCIe PLL update to finish after each write in unprepare
  too (review feedback).
- Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
- Drop ATH79_CLK_END from the binding header instead of growing it, as
  the number of clocks is not ABI, after moving the old clock code off
  it (review feedback).

v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@gmail.com/

Changes in v2:
- Post the new driver as one patch, instead of moving
  arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
  patches (review feedback).
- Register only the reference and CPU clocks with CLK_OF_DECLARE, and
  the others from a platform driver (review feedback).
- Describe the SoCs with match data, and read the CPU, DDR and AHB
  selection of AR934x and later with one function.
- Keep mapping the AR934x SRIF block from its fixed address. It lies
  inside the wireless MAC registers, which ath9k claims, so it can't be
  a reg entry of the PLL node.
- Drop the clkdev registrations, which have no users.

Claude Code (Claude Opus 5.5) was used while preparing this series. It
wrote most of the new driver from the old one, together with the
userspace test of the rate calculation. I reviewed and tested every
change and take responsibility for it.

Rosen Penev (7):
  MIPS: ath79: apply the QCA956x timer workaround in setup
  MIPS: ath79: move the bootstrap reference clock to setup
  MIPS: ath79: stop using ATH79_CLK_END
  dt-bindings: clock: ath79: drop ATH79_CLK_END
  dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
  clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
  MIPS: ath79: remove the old clock code

 MAINTAINERS                           |   8 +
 arch/mips/ath79/Makefile              |   2 +-
 arch/mips/ath79/clock.c               | 688 ----------------------
 arch/mips/ath79/setup.c               | 107 ++++
 drivers/clk/Kconfig                   |  12 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/clk-ath79.c               | 805 ++++++++++++++++++++++++++
 include/dt-bindings/clock/ath79-clk.h |   4 +-
 8 files changed, 936 insertions(+), 691 deletions(-)
 delete mode 100644 arch/mips/ath79/clock.c
 create mode 100644 drivers/clk/clk-ath79.c


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.1


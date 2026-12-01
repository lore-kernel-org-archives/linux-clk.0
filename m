Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141297;
	b=gqWX4aQswkVpK29iMrG4dLHJSRX6VRN+NlbjQRZBSGqudM59GYRtCvJLdhgtrzJyTBaX
	 pyxXIX6qK8zN/xZHx/RqZExVmdxNnIyC+/x7nzfsBFO8/NCutVD9beY6FPEMXItbJGJ/O
	 p95od0TLiXsU0LNikeb4qjGCjxUUmUer/YawjKDGiDa7QvVz6R1XjNEVDQbybimcpbSAr
	 0cSEv+mF4Gj4ZqeWQbJtXG5p5bNNCTGObI0S++GUbbi/9m6OarVcZMI6pNfct1Fs7as+e
	 7FsqQ1qImhoXtaqcNwf0x6h5TGmfnFH7QHd09t8VJk4QpQOtxryNKu45PJLnbidnb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d6DahbK1R61SRZ4beltwZery6hRp72BLIqALlQ3bwTI=;
	b=Y5O1JGjHF8AGUHbC8VcOI/sa9haYqFvHUoUN8Z4oPEVIZ24QfVTqGNG7PPPCdLzxb2yE
	 4k/HrM+4/WFYHYcOyuyLX8eV6iZO9sjqlXxIqIkrADYLt9ADM8EMDujPv8JHRD9AQHlv9
	 HZ8GfMn6noU8XS8rn7drPj12Je4yVXaWUYjwi0wt8aVdJ98LSbSbxpOYg9LcnI47L9RZ6
	 1FkYuk3fsYWveciiy7qiJ3PzJbG/JEZYAUQCAzaSNxIRONlNsslamkjGImalrTnb247HR
	 0LqcYfJnJBS/A1zjkKr8fEZAxnxEYi8CdWA5JTDCu75AP7X8/7PYejv1WF71l+bwcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="h/fS7YQR";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9694606A320
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 16:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9694606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=h/fS7YQR
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8479f46ecd8so4800117a34.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 08:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141295; x=1796746095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6DahbK1R61SRZ4beltwZery6hRp72BLIqALlQ3bwTI=;
        b=h/fS7YQRSzqauadUl9fpu62HlpG9P3yyHR9vjYrKTeErZj3FqVGkN8Em29PKD+z0fE
         eSpNHJMu7y7v0EK+68cpUihdFUkfpX+ntbOKlBiJcU1b3gokoCzECnkYaFkHDApsm/9r
         rkoXEptqwFReug7Pppq66p72Ia3IGX3115ygdMicLm2TC1dKdADNEJVLaVf9LY1bR+U5
         qVVOT/pqAQ0Oze82ud0ySE4gccvAzjpvTaKO+kn2JNrg+qMYXE63uBEM4iqgDbsA+aDD
         nqj/n0Fz9W04JwDfwuA2/8ys8baB0KDH42DRbMi7I7K176OuTJpGSRxIPcXAmukH6Wf0
         bGQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141295; x=1796746095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6DahbK1R61SRZ4beltwZery6hRp72BLIqALlQ3bwTI=;
        b=CNql+79N92eE0ERoT6f0nGyfExbgm0c1psLW9Q7Er2Ney4+E5I0smwNQrHX54ULVMg
         o862QMnnq0YiFPtHP5sQxrXshL2uH8nYYnlK5qmrtmUUhNEnaBMMUXFqwAJC7U0FoJaP
         nyR/Fr6SzFXEPIWUAWDvLarNBpG8kpV8cQid1/eFqFBeCIq4U/21vB+hm7Z3kXTulmwm
         lJ7ycbmE7GuW0cZ22uD0mOS4pwMbRylddASgWXGZZ/OqVG+07vcTVlqM7nORcHySUgig
         Yn5pcyZthM0I2qb3dSmP01KN3OmVt2iz1v4D29bNggrP+rMDKyO4iBvYZB9/oci3r1OV
         DomA==
X-Forwarded-Encrypted: i=1; AL+hErGo4XzNEqKtwHqSgSpYwtw8iZeJ2dIexLltDAWTPiYJj0KMzPEzzj/mcOZv7ktON0QzMSyCY/MrBsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OIsch/0aUipNSiz7TP257v4NSLOdDTM1EdnqYtZKtjdXElQ12
	2ARtHIMWntzlyrkrAxctd8k1eIPC0GwfNU35XVupHQVK1Rbmc2+DcAJh3LsUJoN896w6yGkuBdT
	qGertpYH/qA==
X-Gm-Gg: AZFdTZcDK3BiU5YlHrAwYkRinIlVGJvhjmF3YiZlu9ktKMt8JHw000o3QPu8azCW6zH
	7+Iv9F82ecpnK6yg5sTWibCKZohtmmXkmRcKW7/+iTKdSpC2rhPH82xDa7XKEf9MQarJnfGy0mH
	Yh4SOTIOijetAQTe9fNYiEfIBataPTNeQRhYnTJddNqKDnDIFsfae+tRE3aCRdlS35jZRaBiyzM
	BPwresNUwk6rU3+CysVkRrAyNu05fXJz3bpRdRtqQFJhpCLxE+ZVRE+wXVJENGV7yiVy4WQucje
	Ojy151h4VKBZTUN1IhHZf6Maz5bZ83CmpRP7PNlz38Kq36z3WEATdFYu5pBPuSbXNJ3rO/5h/pf
	LQH5SvUXcayzxnf3ZD1sEjeLZOb+wXcDx8TSjiWSHhWnQfhTjep0uZ9pcbraMR/XBJS87EyvpNj
	Lx77KGVtpUx0yYUm+VKRbo8ditSBCVxLu4DkC6+E06/JPNUYRb+dLmnYGltTcK1ggBbfnhYs3K5
	hrslTeQKclv4gqrh2JZBTzOXoRUk1Hl4QxuPX73PX+4Bt98y/GiMy8ek6bo3FjbvqhJw3eTcRPe
	1XXuGxzPu0iYAo2guWKFWFbe2SzCunAAwCzW
X-Received: by 2002:a05:6830:4ac9:b0:85e:f43c:48ac with SMTP id 46e09a7af769-863158d1e6amr40902242a34.17.1796141294766;
        Tue, 01 Dec 2026 08:08:14 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:14 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] clk: tc9564: introduce clock and reset drivers
Date: Tue,  1 Dec 2026 10:08:05 -0600
Message-ID: <20261201160810.2422466-1-elder@riscstar.com>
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

This series introduces a devicetree binding for a clock and reset
controller, along with a clock driver and an auxiliary reset driver,
to support the clock and reset components present within the Toshiba
TC9564 chip.

The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
It includes a PCIe switch with three downstream ports.  To one of
these ports an embedded PCIe endpoint is attached, and that implements
two PCI functions.  BAR 4 for both PCI functions provides access to
registers controlling blocks within the SoC, including the clock and
reset controllers supported by this series.

This version of the series addresses feedback received on version 3.
It includes adding an "imply" statement in the Kconfig for the PCI
driver (located under drivers/misc).

					-Alex

Version 3 is available here:
  https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/

Between version 3 and version 4:
  - The reset driver functionality has been separated from the clock
    platform driver source code, into its own auxiliary device driver.
  - The clock driver now creates an auxiliary device representing the
    reset controller.
  - A few definitions are placed in an existing common header file,
    to define the interface between the clock and reset drivers.
  - Reset IDs are defined in a header file separate from the clock IDs.
  - The three clock types implemented by the clock driver (PLL, fixed
    rate, and gate) now have distinct zero-based identifiers, and are
    no longer represented within a single clk_hw_onecell_data->clk_hw[]
    array.
  - Clock and reset ID symbols now have a "TC9564_" prefix.
  - The function that formats clock names using kasprintf() now has the
    suffix "_alloc", to make it more obvious the caller must free the
    returned pointer.
  - The clock driver no longer *depends on* the TC9564_PCI config option
    (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
    clock driver config option.
  - The clock driver no longer specifies that it prefers asynchronous
    probing.
  - The reset and clock drivers have separate Kconfig options, and the
    reset driver config option is *implied* by the clock driver.
  - The 25 MHz clock crystal is now defined within the "clocks" node
    in the RB3gen2 DTS, rather than inside the TC9564.
  - Added a Reviewed-by tag from Lorenzo on the last patch.

Version 2 is available here:
  https://lore.kernel.org/all/20261120183212.1264522-1-elder@riscstar.com/

Between version 2 and version 3:
  - Added Lorenzo's Reviewed-by on the devicetree binding patch
  - The devicetree binding now uses @kernel.org e-mail addresses
    for Daniel and me
  - Cleaned up the patch header text in patch 2
  - The Kconfig option now depends on RESET_CONTROLLER
  - The Kconfig option can now be enabled if COMPILE_TEST is enabled
  - The generic gate clock controller code is now used rather than
    implementing a custom one
  - Only the gate clock IDs are now published in "toshiba,tc9564.h";
    the PLL and internal fixed clocks are implemented and accessed
    only within "clk-tc9564.c"
  - The PLL is initialialized, followed by all fixed rate clocks,
    followed by the gate clocks, to ensure each clock's parent is
    initialized before the clock is
  - Updating the reset registers (read/modify/write) is now protected
    by a spinlock
  - There are no more "unnecessary newlines" in the initialization
    arrays for clocks and resets
  - An update to the DTS file is now included as the last patch in
    this series

Please refer to version 2 for more information about prior versions
of this code.

Alex Elder (4):
  dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
  clk: toshiba: introduce a TC9564 clock driver
  reset: toshiba: introduce a TC9564 reset driver
  arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node

 .../bindings/clock/toshiba,tc9564-clock.yaml  |  74 ++++
 MAINTAINERS                                   |  17 +
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts  |  15 +
 drivers/clk/Kconfig                           |   9 +
 drivers/clk/Makefile                          |   1 +
 drivers/clk/clk-tc9564.c                      | 401 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 drivers/reset/Kconfig                         |   7 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-tc9564.c                  | 190 +++++++++
 include/dt-bindings/clock/toshiba,tc9564.h    |  26 ++
 include/dt-bindings/reset/toshiba,tc9564.h    |  24 ++
 include/linux/soc/qcom/tc9563.h               |   9 +
 13 files changed, 775 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 drivers/clk/clk-tc9564.c
 create mode 100644 drivers/reset/reset-tc9564.c
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.53.0


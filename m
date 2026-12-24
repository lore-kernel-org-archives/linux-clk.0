Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097609;
	b=trNLUjWnGXJGV8xSOCTy7rzJtYH3vtdYg9qSnTjpCHt2l6MTk6aJUmY1iWwNO2OxRLz6
	 qo7QHYa91N7CErBTjALtTg8Ak4Hw7SrDvCJvGj8UUNl6m0y0clNR/NYIfD6bnRZ7lsK2D
	 P64vBflPQOOqEuGvY8odRluyFyrrLLvcIGHaUYMEzSb0n3oGFKPKPVw7xIkPFgqVbl1Tq
	 hQ0C9Daatr0FlDC65Ew3BAwzzkxkWNfRZXT92oMItnXBbAdWpNbxdUmewHWf/Fba6BYz0
	 rUwbFyh+ExRRWx1FFOBmOrcsTJEnERLi00gCdf7UHFXhuvaKuSbQH7wqQBzkgZRnODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=ZAAsFgOnS0h71ag8Tv/9pJlQL5zqI514A/1caUdlU+vdL8PO3Dk6AtQRgNv73A/yLYh+
	 ElSc6PpI1s3L0v6bU5p0SpCUPyABNZQ9fefzTg5AhkUx5s09aK8spW2W/n6LhqoKaZ+Gq
	 okpGHhxCEjoEdbwgUMx0gfmRgVK4MORvBNCc9F3qT/FHKvT07tgHIcZgZlhx+i2GuolrN
	 OntqGJ5/sbrVrM/ArjTe6mGA7ReIfYEKEOc9bEvvQhiqHT9YXyKG1+waEgoI9G+XfBKjq
	 9o8GtLM7szlnS9213Y3H9V0Bp4AM7MkOSSZVsj4ksiJ60sxc/BP44EmG0houzo4yXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D43C606A321
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D43C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041910eec.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=wDVbxdlzaXaJAjqMIe2XjqVOFEGZgRkkPufRf6EHjJYbAUz72/lekJ2LrARxf+OQh+
         uilxv2ikmWYjmSrlK9661MLNE+rdC5r8Uh2+hIXejF9bZZsjHZ0VtCWdFFscl6Ho0yil
         IXb0EUXwhQK0sEg0BJJ+ZOJJwTivka3autDcSvSSv681Dx2ZoWFjK6iczYiPD+497W9W
         Y0QdHGQR3GNnPEdE8EeaAgMr3RfvGgjFOcQYY1tsRxPxHyGn3jkDlLQy50O/M8hzAIjH
         YIGO4LUMab74LU+Nx0PYnPK4JrFLwSDCZJi7BKkXE39viw2nfmQS+UISFyEw7HZUFo5y
         EDTg==
X-Forwarded-Encrypted: i=1; AL+hErHNyXrINrM2d0lnbB++fjCfcGizpxxuEocIULHcqZQMlM5rFcHF27s4Lc3ELuWSCXeh8henAO3VLoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzGYtXvYYi4Ud1XveIKI/ABxjgTIopFtUiXY1PBfAvKAfSInbN
	s3WP4zFx5EpgGMK+aaSX/j6jy1afeR/i8vR5sgeDEBYNFK0a7+1J8B+g
X-Gm-Gg: AZFdTZfvdsdrWRjiWPK13Gmdp3amJvEH6dfVCasAg3JwgoAvq+L8aVhbW+wKCRo1stD
	quKrAvADrPUv0tmrFQFrOmRpqtfyNgUpsnZ38zSupwxLZ5eXAwZFJAvq4jrlksujitNUJ+6jDY6
	4Y+UvoAeJXdwV84g/ddLBcqFszQtpJ3ie5aNyWCLNL8Tgd371oD7doUhHdJoPUzJI09g5ez5WuG
	yoIglbGztHZAV3LMzEvyoA+DPmzHZ4hzceLeCIc1Ie2cybmqdhpBe3oVgIostuAFSvN147f4K5e
	b6q5ExrS8HEFf/ENYDtqsGh4foRqFok2y0tXvPP0IOJoFW7Uq8vi31WfrmhNeKDbQfDMbdrFfWd
	uEB6Kwnf80y2iNsp/hn6eg+alePllhicLouWa1ip0dbr+GwTJEJqORFMwWYGOcAGmDzv21aTpR0
	qcO2OUUyu3bmGWFttXFjAsDBoe2g/uZGYDRmTwC1TubRfB3fpDm94V28RxU8mW2ScTWW4hMdGiz
	2Iixs3WTaWfAAkd+t+phqMnIqcxLyi5RIjZkq2MyEd2Wy9fgXenJAHiTlxo0DvBKZgDqSok9Mfk
	u1smj0gHkT8/FK+nwgT4Q+uIQ7D4X2r+0a84ffkMjPHclv3Vl7SVBWE5ZnxWbeRPgEJoMqci2hc
	zDXlQpf4dzaU37fTptf/bdDUDKr8+VV0moWZ7EUF9B21SNNjhDezg4h16OlTgK/gRWg==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0


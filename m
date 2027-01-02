Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898679;
	b=FveSyW+BUUIVCMgIz7sdA2JADMyo95Evi0mL9YkHjPYwNoV4fnQHJrT+8qBuiBE5InB/
	 6OgYMy4gzt8iAJc3AtU/xDKnqXD8g1NWSU9ibzEYdHBCDs9d5C0xwT+68+07HbH16bAYM
	 lVHkk7/8nl7pF7BSPrZ+oR4OHf3GJPS6bDVHIxa/om96axbL9xUqDv4whIlhe/B7TseGF
	 jen14TLm2RTx+X4rNtZhTE5sgJIj/ZdIo0+RxmMZvE1eRNL3Gt8LWb457UvoL7qw5c700
	 sm78c3baki0/idkjmHMD+1Z0X5xmm3EBdYQJabWoeI77AgupJvVZd07FV4q7CCgYqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
	b=Q9czLI1zT4okzdxumKsLLBfW8l5kcgxnV8KagFODeZAZ8nsZ/wgEIKZTN9dXoMM1UaBQ
	 GzW2biCe8OPfl1HB1bH5u91dL8lAyW8dWXrDUA+DS5KtbQISeLPM9KT77iCMI60gq4jOY
	 8G6eyCYEjp9Cvta/IVZ5RsQbypsGoHqX0yTHfw/47nDtQsLFP+SCoJ+CYfbJrUqXzzfwM
	 zz9uX+sh9gC4ViQ5W6mI0nOVJTSk/zXBxTfsd5jKaI64r2vh8S8kGwAvu/EB/ZSor7TXM
	 Z8QcL86cyWXB40YK/BZUnRm5ptVSL2s7wW74WsKIvuNRyvhIRvB8OaCCHpSp0IC7hbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD94E606A688
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD94E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2fa4938ff44so3009125ad.1
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898678; x=1799503478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=OLREzWBHYRPMCGL2g9ROi6FZtYbYHiAdFxvVm2LVvCm+ol0oZBG7m2tLeiVBFH9cBd
         b62y4yu7qTYb4FahMkO+7f4MgIibVU2jE0lH/SOjjUKzFZGjeKWl8jSt3+WKKAt+bDt2
         bd5/ICYot8Zbf6zqRFfjwZCAAUD26h/rKcaKa0d436Au3HjwsIFNelfSdnebiU84Q3Xg
         Ss/Y2oxYjAcS/fcu+WVq85vKNxC/1cppahcitrxdpf5AY3m5preq7Q41vy+llA35X3OF
         9DFQ4XG4dXFl9zyp7PFT5GKKSNKK4dJCmmDj0Ipng4sqVRBBgrUC8P7B+oY8BreHU0mJ
         Y7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898678; x=1799503478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=SrEqL2IaMIKPkIjLDxEH97dZz9VM1G1OYw6OGyZITXdHoUiYVlMaje9fgi2MSIYaZ3
         taA4bfEv5XtZfGetnpsFUVEXKJaFgFhozFpJj7Mna9QwakVr0BJV1Vw47aX8W1sxEqCD
         aZfVNctmMKTXHOureHGMnGfvC4Fw098rWEsSZcHZqbXmcgAi2JqjKG94yRTPCeyp6nT+
         kjyRVySxwdBWYj+wq+kzmN22c6BBSMk06AAInjsxmmBoagWAel+Gcycvrbu27P8qrxFi
         TtYx9oHSPH+Yj8V9pX3II1Pl6mipJ1TQEdljtN3jCS6w75jesfNG9u+7LOqJZbV41kuE
         NE2w==
X-Forwarded-Encrypted: i=1; AL+hErHiQW0IscBrp7dQJ/Mt4N4WZCvGMgzNsVIaWSBmwcy298hpccV7thKXizX6qy9bfijth0GOD4Q8nak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmunKdnmfZTjkX4dV4Jfh5apKTZ3ONEcUYkwUe3VWBtdk9av8X
	U8uCfE6363Wyc9o+PpSFx5283xLcZFEPn9h1z1smeMKhOa5sYso3oG2p
X-Gm-Gg: AZFdTZfZKU6uTJJTfRuOn2ICqG0DztmxzS1+KCwmpneca0gmgp4oh+w1NFQ6jxbBSfv
	0ABkFGrQ6nW27P4FjYkxz2eAB90L8dA9UxUpsHxkeWLR1RCfQ3wA6rYVpq5X8hCEhmYSYc05rGK
	0+atzpqKpvkZJGOB3LdI5QHL+sG6cfX046LWFRc14ZsoZaQF5/QagsMxtDfwFzgAw6D8ARbxQWy
	YU1c3GQ8hPN1JogOfDCEUMdbUtp/kSDFa5pSCVMCe8lnhjrFEUnkYFK08Iuzpbq8XfodTPtt9Rp
	j0kjJbT4XehEUYIPsEIK+IAyXIAR07XkMq0HwCcqiNtBA3CEzUhDKRz/6YwOPqInFCk8bT2lctG
	nkHYR5KxA30XUv0w4rVPYLy4UcjZum2bDoFjCe2JQEXgDTml3P2AmqYLKeHOnrGRsXXHtEf9UuQ
	1z1bNT6DpmbrfqCHlDrVgMp0c/rPBPNzsYdi+EnC0DPLs1TPdHeEzgkyKsPizTNhK/T+vvKVJkP
	uXV1t/BhGwfLeeBJtgX6KgUZW6LtRPJ7rG/5A+I91uwbAt/wLaUFbSH66yQc0CkZjhq73QjtSzg
	ozFWuKZrYO4vZzjgTPo5mJ66XbHi9rznGuXiXXxw5l6stESioUvsVyHRkmloPfvhIXMF3FexXob
	/Ztragnd3CkfldP9M9ml2RYsmISZF7eXNPgnu9hNRlBIok7AC
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr260972935ad.3.1798898678004;
        Sat, 02 Jan 2027 06:04:38 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:04:37 -0800 (PST)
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
Subject: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Sat,  2 Jan 2027 22:03:55 +0800
Message-ID: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Changes in v2:
- pmdomain: use designated initializers for the BCM47622 power block
  (Florian)
- Collect tags from Rob and Florian
- Link to v1: https://lore.kernel.org/r/20261224073316.285601-1-hjf3108@gmail.com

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
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 44 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 299 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.98.0


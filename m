Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911523;
	b=U5HMzx6Mb+zsouSrv+J9nS5UgkcjSPyCzC23qKn9GGJshUr1aqIa+cMI804BvAIo0/aP
	 LyCfjMUpOYZMYeGfbdKrqQ4jrvGKT+iZmLq0UP1mLLoOcdlip1z8l9aPp/3HuTwCAqrUm
	 PLLlGtQNAewhzNMDJx+qTrk1D/hiwb4PhrSq52bXG0PfpTXCD+fLzMbVO+l+ulugj+tuK
	 Zfsj5WiVpCPs10Oz6uEE/iKBxjKqOZcdCe7W3PRVrGEYAI7qtovz0Fv9jj+UEXHsM1XMB
	 q/r7uNfNRWPJmD949P8zNzZDlTZnY+1WJfjY4i5CvolS5lu2/fAbE22GuunwAmq1KJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911523;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=osvtowbtDyuucNAVbXVRWQrWND1uScJPPwsUKT9MziRwGF2Sru4NEONNuuSuOzOVjUI+
	 uNYw+pyCAG3Pk21wyqTRSYFu69ewPEQftR3hAHYQN+vr4vRi9KjicB68b7aWca9LospQ2
	 3cmV6OTZVGhbMsPabJNmpip89e/k9nHtyTXZhm3GHRMWqYQ5fxyUq8TUbIBr+8Q/hzk2w
	 dwJtLRc+zd4T2w3meikaXKE4tBH1nW7rfix5HBkkQ3jFMz6+taqpsA53Xn9s/Ttmaf2xP
	 k2WhSAZZMbg17ZMmQldT/mFO0cL2sD3bTn/+u3rzkc/BXUSJprXzyQYzx2ODgMqI7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0547606A6A6
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 14:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0547606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 006CF4E41949;
	Thu, 10 Dec 2026 14:05:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C119D604ED;
	Thu, 10 Dec 2026 14:05:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E06811ED1283;
	Thu, 10 Dec 2026 15:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911515; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=dvK7pjce01y3OoCnV6UMrrvHORTibBSPeRo7D8Jbmr85ZLsVaVYzoCLuUnkH3tIEAUo4ro
	QTxm8bXiIoFqknZ0Lgvt7X+h91SSqalWabJg5JR1czHJSkZGjTb4c+ha/qZuN+qJezVqk9
	/zyIY3sZhqrGIWP5xH9t6iqcdfP3pl7A6dHqkgXv/znuNE/mJld/h6/+dI15RzNNgpy4fK
	69OXzsd8B96PicEn+HzGYSZNeVavU7MJrKHU4QVNozinrT22CwiH3ASYiIH0SJW5i97F+Q
	sKQCBu5707w00WXq2QEjejHJFrmWKFv/fxT8REtvBftYjAYk8sMkahDrEMUl3g==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v10 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Thu, 10 Dec 2026 15:04:52 +0100
Message-ID: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Here's the v10 of my patchset that adds partial support for ACPI 6.5
clock resources.

It tries to address the concerns that Sashiko had on my v9. The change
to the clk/clkdev was becoming quite big, so I split it into 3 small
commits.

This patchset was tested both for devices that are probed at boot, and
also through hot-plugging of ACPI tables using configfs. The ACPI
clocks are correctly probed when a new ACPI device is discovered, before
the driver probes, and are correctly unregistered when the hot-plugged
ACPI table is unloaded, after the driver is removed.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v10:

[1/4]:
- Fix deadlock occurring on the error path of acpi_dev_init_clocks()
- Move the list_empty() check inside acpi_dev_init_clocks(), now
  protected by the mutex
- Fix comment clk_get(NULL) -> clk_get(dev, NULL)

[2/4]: New patch

[3/4]: New patch

[4/4]: New patch
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Add helper function clk_find_hw_dev()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   8 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 210 insertions(+), 15 deletions(-)

-- 
2.47.3


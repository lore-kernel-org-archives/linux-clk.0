Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911549;
	b=Bkmr14GJWTHoMss6JF/fmh+m42wbJkMdPqkIy6u1Cww5tNL5tHzU1mQnlX6OULsHP8BU
	 twLN2kljjnPn6fN+zpZDjZCPFWhkzeqgfzFuFZeyRX3Y+JY7cSFPPxmbUnvNEXMxOMmwJ
	 gqwqldnmyJFKj2NTyAWyf1FH/aiBrDfa0fzP8puPc4gtGe1pt0SK3dvDMdV6HUtQYocn3
	 WXblh4UlCN+vNgviZ2bPznWCMhx/VycqXW3YK63qGIn4yHkb0vqTEeW5d6kZVkDevsIP2
	 jWQMGiZTMVqwbVuDhoBj403fA0zQG7W//XIeW2Fw+pc7/724LYRlkGQa9E0Qp5WTqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911549;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=KDK/bcCDI5YqSL6M7wFXKcjKnfvcop/yZ/V42QSS7pU=;
	b=iMY3Iq3CjCvNhjCb9UDCsqMUIdE5v4a2WBGw5B14s2vBN3Wnm9V5xYcdeYiBC1I5WU0e
	 jOFb0DUKNmpqt4/rgHVmzcJqVqDvgheLmWHFEpD8lkmNUpR/3neGPSFMwl30EQLItsvut
	 whhCM7SXmnF48ypZE0u2KtMYh5awc8HN59Jc3XxzM1NMn12zJDKdv4I3TiRKSP6oY7ij8
	 EJgBzZKwiRj6SAQf/T4dex8jBO7w2jm4/noShzQvmAy9SFBT/SCTKwS2gTEV+10dtpunj
	 xkC9njgzkF8JqLR12tAfrMwtyMGd13gG/lklyTy1n6gbiYK9BIG1Nvcz1T9cHCwVIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rV3iNCfi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B742E606A338
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 14:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B742E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rV3iNCfi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 67CEEC08CBF;
	Thu, 10 Dec 2026 14:06:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C006604ED;
	Thu, 10 Dec 2026 14:05:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EDACC11ED125E;
	Thu, 10 Dec 2026 15:05:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911540; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=KDK/bcCDI5YqSL6M7wFXKcjKnfvcop/yZ/V42QSS7pU=;
	b=rV3iNCfiqUiXT82fEZFF2CTOKZUH2aoPh1mLzkOwv9QK9AwugEe79TpZMparcfaW4zYWMb
	WIZfiNDJX4OVIADXPJPR6ydMbp4Gkf70eeq/PVH59oFSzkwk9y13RXKtcVsaV8Ko6Vv+34
	oGh2XmgFWkNTz/Ez6A0gNBfXI31xwDm4OteONiDQBKRrZpeTclOUYDEiaAM+Kwqj7GDThK
	gzLIiJNc+dBoYYjfIhxt32kh/iHweQudELZexWe5WMtMBjwW7WWz40r7Cv5DUPVCIWUzye
	qaJe42ptCUMy3O0+HrHU/oQmfb0WPgUp5vsPuUs14+DRIxH1F/KkondfsuGJ1A==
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
Subject: [PATCH v10 4/4] clk: Search clocks of ACPI device with its companion device
Date: Thu, 10 Dec 2026 15:04:56 +0100
Message-ID: <20261210140456.147872-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140456.147872-1-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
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

If the device passed as argument to clk_get() has a companion ACPI
device, use it to search the clocks, if we can't find the clock using
the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v10:
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

v9:
- Search for the ACPI clock *before* the regular path. As we now search
  the clock with the ACPI companion device only if its name differs, we
  won't be shadowing an entry with the same con_id provided elsewhere.
  This makes sure that we respect the precedence of an entry's dev_id
  over con_id.
- Only use the ACPI companion's name to find the hw_clk, then create
  the clock using the regular device name.

v8: Reword commit message

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index edb0deb07107..7d6c1cfea03f 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -6,6 +6,7 @@
  *
  * Helper for the clk API to assist looking up a struct clk.
  */
+#include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -37,6 +38,7 @@ static DEFINE_MUTEX(clocks_mutex);
 static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 				   const char *con_id)
 {
+	bool acpi_clock = con_id && strstarts(con_id, "acpi-clk");
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
@@ -63,6 +65,12 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
 			match += 2;
+		} else if (acpi_clock) {
+			/*
+			 * ACPI clock #0 always use a wildcard con_id, avoid
+			 * returning it when requesting the other ACPI clocks.
+			 */
+			continue;
 		}
 
 		if (match > best_found) {
@@ -78,11 +86,18 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 
 struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id, const char *con_id)
 {
-	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
+	const char *alt_dev_id = NULL;
+	struct clk_lookup *cl;
+
+	if (dev && has_acpi_companion(dev)) {
+		alt_dev_id = acpi_dev_name(ACPI_COMPANION(dev));
+		if (!strcmp(dev_id, alt_dev_id))
+			alt_dev_id = NULL;
+	}
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, NULL, con_id);
+	cl = clk_find(dev_id, alt_dev_id, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3


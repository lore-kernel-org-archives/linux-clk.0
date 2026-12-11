Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956182;
	b=NOrodRaBu1zAjIxPSSnGAjUkL/t0xRPvNvTcNc5LIpx61TOH7ZREFmn2TjfcD9XI4Ej7
	 1+aI6vHjPol7LYobfz6GBONV1oklvUvuQen8v7Y53UNCX8Ua0ar66uq9URQL4r+GmF/YV
	 /Pu8uHN+3YEVkfDmiHc37khAWayFLBBoWJqpvRPvYkmJzQJS0j7hb3ZoFopYlqoWcaiVX
	 DPE2tChDERbW3wKiJwUR6ch08H6dutX5zy86rs+pEPMcR5aG5C/OiEJzmM7DPKZz6yBv5
	 jRxPMmZgzI5Ilfp27NB2TCSORPXVchiCJ1H/UfR03Z+PMh3IhvzUG0/Mg7V3F61vA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956182;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MlOV15zkIQrwFm9GqrF6fMWltaAsKdQ7PN3nvFt/kew=;
	b=ZA60VILDE4UdIq9Rn/3OwGqlBzB/AcaUA+4p6fAn/JaFAL+LIyXVCSo4gKOV73uMpqmp
	 8EwLVYsW9Ssl6GMfIyOXOELrmwbrxYRNLtdP9PC7m54xnSFSAxcmTYcMS+CHqu2dIMkEF
	 kS0Ll2iIJWtbtLW4KPhtrPDOTLh/c0od/ljuGISDPKk3kiJ+eO9StbYK2iro+jQqfgJAs
	 78T8QITBd/xpg0kXuJ+v93+CydwoNOi65mkbEotMHq8nEnOow6ZKG04VinrpmJnhD2t4b
	 wy9NbDdzOzbH4a8EUI6LA21RxDBUJ8KFLM2JdAmLlc05z6KkQbgCuCuMdQMy1EmVv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=mgZh07lD;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED77606A325;
	Fri, 11 Dec 2026 02:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=mgZh07lD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ml
	OV15zkIQrwFm9GqrF6fMWltaAsKdQ7PN3nvFt/kew=; b=mgZh07lD8DQ73p6ZLo
	gdJ4zsvgerQmrBgQcxThNjNCIm33Yol1WR9nFKE/EgpBwZJ9hZaEIszZoR9BRfDT
	DTscne5pz020LzOGlT2G0hb5bBnbDYqaim8UjqdJ+/+n+CTJ58MJedPVP2apwYt3
	Jp+ULCjk97Bzi/IcQMHQUU+AQ=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33+3vXxtrU5_8EA--.1072S4;
	Fri, 11 Dec 2026 10:29:04 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 2/2] clk: renesas: r9a06g032: Balance PM clock list references
Date: Thu, 10 Dec 2026 21:29:03 -0500
Message-Id: <20261211022903.188410-3-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211022903.188410-1-chenxb_99091@126.com>
References: <20261211022903.188410-1-chenxb_99091@126.com>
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
X-CM-TRANSID:_____wD33+3vXxtrU5_8EA--.1072S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr43XFyrur47CrW3JF4Dtwb_yoW8KFWDpr
	4kG3sxtr48Xr4kW3Wvyw1jv3yFkw1xKay8G3yxGwnaqFs8J348JF1IqF95uF4Ygr95uw4j
	qF4DGr4Uur1Dur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRI4iUUUUUU=
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBlRC1e2sbX-AP5gAA39

r9a06g032_attach_dev() calls pm_clk_create() for every managed clock.
Each successful call takes a reference to the device's PM subsystem
data, but r9a06g032_detach_dev() calls pm_clk_destroy() only once.
This leaks references when attaching a device with multiple managed
clocks, such as the RZN1D-DB USB gadget controller.

Create the PM clock list when the first managed clock is found.
If obtaining or adding a clock fails, destroy the list to release the
reference and any clocks already added.

Signed-off-by: XueBing Chen <chenxb_99091@126.com>
---
 drivers/clk/renesas/r9a06g032-clocks.c | 27 ++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 4922233cc..e728345b4 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -742,8 +742,8 @@ struct r9a06g032_clk_gate {
 
 #define to_r9a06g032_gate(_hw) container_of(_hw, struct r9a06g032_clk_gate, hw)
 
-static int create_add_module_clock(struct of_phandle_args *clkspec,
-				   struct device *dev)
+static int add_module_clock(struct of_phandle_args *clkspec,
+			    struct device *dev)
 {
 	struct clk *clk;
 	int error;
@@ -752,17 +752,9 @@ static int create_add_module_clock(struct of_phandle_args *clkspec,
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	error = pm_clk_create(dev);
-	if (error) {
-		clk_put(clk);
-		return error;
-	}
-
 	error = pm_clk_add_clk(dev, clk);
-	if (error) {
-		pm_clk_destroy(dev);
+	if (error)
 		clk_put(clk);
-	}
 
 	return error;
 }
@@ -772,6 +764,7 @@ static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
 {
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args clkspec;
+	bool created = false;
 	int i = 0;
 	int error;
 	int index;
@@ -786,9 +779,19 @@ static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
 		index = clkspec.args[0];
 		if (index < R9A06G032_CLOCK_COUNT &&
 		    r9a06g032_clocks[index].managed) {
-			error = create_add_module_clock(&clkspec, dev);
+			if (!created) {
+				error = pm_clk_create(dev);
+				if (error) {
+					of_node_put(clkspec.np);
+					return error;
+				}
+				created = true;
+			}
+
+			error = add_module_clock(&clkspec, dev);
 			if (error) {
 				of_node_put(clkspec.np);
+				pm_clk_destroy(dev);
 				return error;
 			}
 		}
-- 
2.34.1


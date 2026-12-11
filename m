Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975103;
	b=xbN+waEVXj+rk7fmnlA8iZksLiujgeRNZdBaSomo7K/sPK2PpyYi1ZH7FKw15jgwsP7p
	 7+B6p8hy0rf3VkQsGb0on4u0nsP4uu8gY6d9LWMHyyKhp1PQhEeY0w4WcALtZ3JsKghb6
	 tpP+5TEUF67ds/gPVHOJo3SAHQRCFwi7vcjoYqnvAMI8hdR6YEbLBLc/T5nvM8Yc0Axwc
	 6lIH6WVcX98OozPzdc2/7sShiQVjgp/CFz2sgZzL+IhMgNURgwsy63VUZojtOFzJALfim
	 lx9S8y5uBcxFX28YdkWsVWU31pJhYkAz1H7RUw+CI49Tw/W08gcew7OoQg5Co0ZLBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975103;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qo6QwcnyXa3C6MTml95/QKsM7gx7Dj2a+tZX6YfdKRo=;
	b=DedUz3reS1vLuXw/FAHO2qY5T10PaOcU0XXphMqhFb0FHT6mKV+QPPQ9gLo77AnB1zE/
	 STLGpQ0pmSmNjpzwGDLWFFpgXoHvxtCNH61Ednfw/EChMp98DUTQTdQqS9Cl78YxO6kW6
	 ynwo3Kp3YufCjTEEfQvLqFG5dH2PuWr8yPGLNYk5ys2ZkZ9cT9ZozHF9LdJGPZsZ/Jsdx
	 Zs5vas0o2A0Vr8YC7kESmnyVrurB0waQJd4GlwK3z9W6vC0GdTeYwHtkAt6zpfkRHTGF/
	 +hX2vYi7hkm1rzyQBtBh5woD0BWECujyspHAxORpdqkXiVdWcU1VdVMKDLKV5J/XogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351A1606A33B;
	Fri, 11 Dec 2026 07:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351A1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:9235:72b9:7188:4cc5] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xbvJE-000iU9-2Y;
	Fri, 11 Dec 2026 08:44:52 +0100
From: John Crispin <john@phrozen.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH v3 6/6] clk: en7523: populate SCU child devices
Date: Fri, 11 Dec 2026 08:44:44 +0100
Message-Id: <20261211074444.1685895-7-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211074444.1685895-1-john@phrozen.org>
References: <20261211074444.1685895-1-john@phrozen.org>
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

The AN7583 and AN7589 MDIO controllers sit in the SCU register space
and are described as children of the clock controller node, but nothing
creates their platform devices. Populate the children once the clock
and reset providers are registered, since they consume both. SoCs
without child nodes are not affected.

While at it, switch to devm_of_clk_add_hw_provider() so the provider
does not stay registered if populating the children fails.

Signed-off-by: John Crispin <john@phrozen.org>
---
v3: no change
v2: rebased, reworded the commit message

 drivers/clk/clk-en7523.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 775f114d071e..7c4d611fb67c 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -5,6 +5,7 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/mfd/syscon.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
@@ -2100,7 +2101,6 @@ static int en751221_clk_hw_init(struct platform_device *pdev,
 
 static int en7523_clk_probe(struct platform_device *pdev)
 {
-	struct device_node *node = pdev->dev.of_node;
 	const struct en_clk_soc_data *soc_data;
 	struct clk_hw_onecell_data *clk_data;
 	struct en_clk_priv *priv;
@@ -2127,7 +2127,12 @@ static int en7523_clk_probe(struct platform_device *pdev)
 	if (r)
 		return r;
 
-	return of_clk_add_hw_provider(node, of_clk_hw_onecell_get, clk_data);
+	r = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
+					clk_data);
+	if (r)
+		return r;
+
+	return devm_of_platform_populate(&pdev->dev);
 }
 
 static const struct en_clk_soc_data en7523_data = {
-- 
2.34.1


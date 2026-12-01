Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153847;
	b=xwquiNuH8qwUiPRn2YG0NbQW21jN/bmLJ7PgvE/im5nssMPiQGcPQTNTORdS1QAroQC5
	 XMacfjauahJTSBdCKi3+pFOmH0DSD8OybZ8gUNdYCUKdz8lzoLfwRwtnEf0/9iVyjcFRy
	 4UsXi9aaxf6apcDmH/vLt6uM1z53RXygjrpZ12P3UxEnKt0drab0ZjVYrn6IBJqH7Pnsc
	 NGHLMXsLQyNARSrLU9xsp+aRcUlgYJAt7p1mQa7w07Ar0WTYxDLSygcFfbMQz64MV30fc
	 pT5IJ3KJ/nuQuApD2eEjCpRrVjk/I1ItAVKf8rQD6AzwMswHhEuH+En8OTuI0xRpupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153847;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VP2jonSjsI9PLqyQcx7mZ0eAfz3BDhC2cYuSJ574y0k=;
	b=jx18q7hfRlWXF4NU4H5socP7lPmjITdDINiXwQwzLRtZn9vhNoNfKG+F3DWmsv5ldYma
	 50SKVG/6J/CGl8c20QPdskBMXbis6oe0THnSScPlWnYWhl0wZlgim+9a/gLC6xE6E3XXq
	 M1JNgqQahTiSZvQ1CAmRpWcxLJt8rwlnbND3flRFi0YOo9HQwuM+jjkBFffkBKutKAWHd
	 ipD8YbuyjqKZqrJbpE4lfAtRab0EuQqhQHKJNOfhhln275hzjN38Oi6nbeT9IPqraGycT
	 A/FPZ31bKwiYC5gXu5U2EgQcbFVQXD/1Q0al2BXZ5arUsC/y3lG7A0azcsdzOM2nU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9163606A336;
	Tue,  1 Dec 2026 19:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9163606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:bd72:1c73:6cc3:2cda] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYTfC-00At3c-1d;
	Tue, 01 Dec 2026 20:37:18 +0100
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
Subject: [PATCH v2 5/5] clk: en7523: populate SCU child devices
Date: Tue,  1 Dec 2026 20:36:57 +0100
Message-Id: <20261201193657.3072138-6-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201193657.3072138-1-john@phrozen.org>
References: <20261201193657.3072138-1-john@phrozen.org>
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
v2: rebased, reworded the commit message

 drivers/clk/clk-en7523.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 775caa54d89c..195b33f010fa 100644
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
@@ -2106,7 +2107,6 @@ static int en751221_clk_hw_init(struct platform_device *pdev,
 
 static int en7523_clk_probe(struct platform_device *pdev)
 {
-	struct device_node *node = pdev->dev.of_node;
 	const struct en_clk_soc_data *soc_data;
 	struct clk_hw_onecell_data *clk_data;
 	struct en_clk_priv *priv;
@@ -2133,7 +2133,12 @@ static int en7523_clk_probe(struct platform_device *pdev)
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


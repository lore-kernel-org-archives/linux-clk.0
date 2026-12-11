Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975104;
	b=xw5DsVInHe2w38PyV6dhRcpHPXCSZLDpyT3c8vAp+ADGDfriC+ARcsZ1x0FEMAgTYii7
	 b/3EghU+sp3KBM5XBpa5kdJMaMxxsT9UiBKR4t6bQCsa/hkXri6+tlmASJEycNGXUfdJj
	 268QZ85kmsXc1kMKT4H+rYMRxxe6Ho8AVY8Nvh7T5qdaiQC9CNE39xUVdCCwhy9IEBjws
	 q2HGF7rVqjt+2gFV+LKsPAvOGDf0Y3unwyVgT9jA+60duRuV3Ik2hr0YjrqQc+fGbTnnA
	 V8gdBYGQlnYx9FdYP9BIk5QmAgyXsQ9SNKHZWD31TUjWW9fav+qt8uK41frZNx5yCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975104;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hs/iFLlaVKB1OgO+xdwxtA77MDSV4t7dmK3KfIU/DEo=;
	b=IvwuJ92imZyy3aI9NPxp+qL3l5zo+xGRIlJu5Sc4Urp2HRuWj88WtZl/WSrG5L4RvXFP
	 KrHHFvuNO2aEcLomYcWsm1ZA+EuqLEAEpESsESC3Oq1R62tIjNksaAHTqQvhNdQeIGXXH
	 eJPH9izTfuUvQSYd9J07BeDPT6YaXYyk7JPXzgTcLttVPjeM3ZviO587uBaAlSjMY3Bny
	 YswTecSu+WzbsmRDGC5U09SVUL5InHA3qkOM07tdpteaKGTGn6FUA5PFB+fxBAcFXecWs
	 2roxr3vQzetxWq1cwFVZdc0exiQVKZndsm8E4Hxy1435ibdVyGwxOipGzCsE1iOZuig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35106606A339;
	Fri, 11 Dec 2026 07:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35106606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:9235:72b9:7188:4cc5] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xbvJE-000iU9-0L;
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
Subject: [PATCH v3 5/6] dt-bindings: clock: airoha: allow MDIO controllers under the SCU
Date: Fri, 11 Dec 2026 08:44:43 +0100
Message-Id: <20261211074444.1685895-6-john@phrozen.org>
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

The AN7583 and AN7589 MDIO controllers live in the SCU register space
and take their registers as offsets into the SCU node. Allow them as
children of the clock controller on these two SoCs. The other SoCs
have no such controller, so the child nodes stay forbidden there.

Signed-off-by: John Crispin <john@phrozen.org>
---
v3:
- forbid the child nodes and the cells properties on the SoCs that
  have no MDIO controller in the SCU
- dropped the Reviewed-by of Rob as the schema changed
v2: rebased, no other change

 .../bindings/clock/airoha,en7523-scu.yaml       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
index 7dc929f8586a..072833923837 100644
--- a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
+++ b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
@@ -65,6 +65,18 @@ properties:
       for configuring and read the base clock sources, dividers  and
       clock gates.
 
+  '#address-cells':
+    const: 1
+
+  '#size-cells':
+    const: 0
+
+patternProperties:
+  '^mdio-bus@[0-9a-f]+$':
+    type: object
+    $ref: /schemas/net/airoha,an7583-mdio.yaml#
+    description: MDIO controller living in the SCU register space.
+
 required:
   - compatible
   - reg
@@ -90,6 +102,11 @@ allOf:
     else:
       properties:
         airoha,chip-scu: false
+        '#address-cells': false
+        '#size-cells': false
+
+      patternProperties:
+        '^mdio-bus@[0-9a-f]+$': false
 
   - if:
       properties:
-- 
2.34.1


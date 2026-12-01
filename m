Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153846;
	b=CJYrHX86YRfjKl7nD+pzmZugCw1O3cxYoddLmb7jYg8MikGq5BcqTZXd94g6WcQYzbif
	 y2+sHs4zyV14sLws/Qr2ZLlILC9OhIlEwsRCJBuu2EwNUMAOEUg1rXGKncJL8WyKEQZH6
	 yzniz6ckd7cFdr33H28fDlUZPzUHsb0LL5fQzEbNYfgusH7MZoJJTn5uU1zztjub41z2u
	 YsIhTtOm3eiqTA0NiN8y4EggQZ0yTz4q6QbMXLx0XQqeUVgJEkmdg+CLVDWJVJvqvzvKV
	 e6J4k8uo4BJ1/SKF/d3dHfgFpUpEwOWkUbmyPWPdXbhz8nT6VdJghgbQ/BbS1okcGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153846;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pyU16K3lw1SfCgVfVRNahmpMg64cTpuOsv5qPF9YWFU=;
	b=YG7MwAGPSpBYMAxtu6UspjkbFPsoSwPeYDwQIzDXy5WHO2+nl96ZPJjGrWmrJreVrUsp
	 c2NJEjtVx2tkyB7qw8xSj+I8Kj72/iasn3JJnccbxGlAU2VVu8prSdu7hJbmQfivoxeXd
	 y3bkhHViexF6OG1c1Lp3LaiyJ/ewu4h4YhUddzs9YNb8yI4E639n4CQ+ikLVHl41OL7B+
	 r2LwDEMZIIWFqpy4DFxYZsCEm36py/aceq8jhY4xlgUxAQ5T+iJA/xSZz22n9si5ivwnc
	 EsRlw+gSMudjF18WeiVhJdazTfnHDgG3IkTduzklhiokaGK8Fao1M053Zj9Y7aOOBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5B0606A31A;
	Tue,  1 Dec 2026 19:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:bd72:1c73:6cc3:2cda] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYTfC-00At3c-0J;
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
Subject: [PATCH v2 4/5] dt-bindings: clock: airoha: allow MDIO controllers under the SCU
Date: Tue,  1 Dec 2026 20:36:56 +0100
Message-Id: <20261201193657.3072138-5-john@phrozen.org>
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

The AN7583 and AN7589 MDIO controllers live in the SCU register space
and take their registers as offsets into the SCU node. Allow them as
children of the clock controller.

Signed-off-by: John Crispin <john@phrozen.org>
---
v2: rebased, no other change

 .../devicetree/bindings/clock/airoha,en7523-scu.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
index 7dc929f8586a..5fa885e02544 100644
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
-- 
2.34.1


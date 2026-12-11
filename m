Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975103;
	b=1xyF0wN8QqspAgQmCohriVoVE/MCtMBp+fZ7vD9DRDXal513NqLwLc80Bwh4NES5953R
	 xFEL7m5A8FmDebeQ7lwAyqugrNr0w29AwXH2r0AItsCumt1IPqwRqzHG+iWHFb8l3X27M
	 xqcdd0ufn4wL+OVXM37m2mN44TVzv17SCV/8m5aeR6e8rulLGfHDZzmEYkJxfCGvgIVG3
	 +PTi6+1Tw7lzR2Z11A+SJSqmHVl8hpgI6JcBAns18FFes0cByIDpznjPTdgbKVgbxCaQ1
	 2/sqDpce5Qv7Stm5MZLWwlnFf8f9+lbLm8/cizIG1oyu/uvelJF0C01F2Z1SAHCKDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975103;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AYNTz0QRtKzZx5JmPt/eDl3j/iaaoJCvUJ8RtHqGNzY=;
	b=3E5Lm4qYxbKUQDpMCOlDMT82OVWxnSTwFjsMYH4FCaZTnbDvTgsjaq7LUZWWHsR7HVil
	 SBaeL+ZPSfKuQ1rfi0qcWN2fIwLLLJ4ug7xPUfLcZh5Ryf4rczslEkZVxazIIMYMcrpfv
	 JdO1tkh9a8iX/flvfrFRG6iS5OG3MvTBvvcePiJ/2LB6+bfHGnRjXqxr5unqGPUwr1X0I
	 hwcwo7XPwBPzuiPn+gVWZxwgDov4CEd0EE7iQKY2b75a9x/aaiREHErT+LfJLvN9+rbdK
	 heT0SUd+64G8AYI5Bs3YpoQRw7FgkuAauT/HCTTJS1PflcU+Q7iDPFAJvcMoMgp8fMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13375606A335;
	Fri, 11 Dec 2026 07:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13375606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:9235:72b9:7188:4cc5] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xbvJC-000iU9-0S;
	Fri, 11 Dec 2026 08:44:50 +0100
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
Subject: [PATCH v3 1/6] dt-bindings: arm: airoha: add AN7589 chip SCU
Date: Fri, 11 Dec 2026 08:44:39 +0100
Message-Id: <20261211074444.1685895-2-john@phrozen.org>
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

Add the compatible for the AN7589 chip SCU. As on the EN7581 and AN7583
it carries the clock source and divider registers used by the SCU clock
controller.

Signed-off-by: John Crispin <john@phrozen.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
v3: added the Acked-by of Rob
v2: fixed the commit message, the chip SCU has the clock source and
    divider registers, not the PCIe ones

 .../devicetree/bindings/arm/airoha,en7581-chip-scu.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
index 4a10d024f5fa..a0b9c426a595 100644
--- a/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
+++ b/Documentation/devicetree/bindings/arm/airoha,en7581-chip-scu.yaml
@@ -20,6 +20,7 @@ properties:
       - enum:
           - airoha,en7581-chip-scu
           - airoha,an7583-chip-scu
+          - airoha,an7589-chip-scu
       - const: syscon
 
   reg:
-- 
2.34.1


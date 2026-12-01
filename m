Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153846;
	b=NXP8htKf+p2A/bcVtIdWZk87eIChQ8yCgE+BWC3ov8aTAYYMxDOXqTPUCdPmzMzJUfGj
	 jidG3db0mcFVA9HClM9SbH4mgBCxtlN31qZCYYceQ2VDfEASBTe/aDM8TUugyNEo43k0T
	 QmuWaOqTxCkWEANz+1ey5KzEcgIZ9TwO6MONKuiObbAUXKQbtnAfkKp84uO16sDxL3KZd
	 rcklAPtP0u5tngFvVpP8Z3PJL0gV99xqcU6ctif69CDemL+o75HGYq1weEyrh3jfn/MJu
	 3uCPba8IL3TjIGds+KwHSFZ+m1SEjUvXmMNyAJOWv37PAXF/4FlPZM1s9KRM20ytYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153846;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2DRyMSsmMMwXUmvW+fXJkx1ssCg8m9PyjwqAKwjwvUk=;
	b=q5qqwWA2QCXQXPiTPNM4tSzfg4H1VCOShJsnEH13lFcjR03sH0Ipw9X0zZGujCGgbXMu
	 S+j3Y1gnGOe0AqkL+30j6Mic8UZ6kSpyHZvsi/xD8Uenk5fHBRaYnewiFLC87V5s77g4X
	 mg98ocVXRXJSpX8xiSGKTsX4SlvWZX08R93VB84vtUrJ/46Rkg22hdbs4KtXLLTlek5Cx
	 aF43d/Wtvk9zcngCHNOHO/PRHO4gR/DMy6YtYRHlwuEuEDOoEkFWv7StcKlQA1Gj9ybaL
	 E79+ZCbRe4Hjv3NKhST4Qw4jFVWSbxdjwt86z0V6AtscruiD3e1AcbjRNwRUCQ3OzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6C4606A320;
	Tue,  1 Dec 2026 19:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:bd72:1c73:6cc3:2cda] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYTfA-00At3c-2x;
	Tue, 01 Dec 2026 20:37:16 +0100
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
Subject: [PATCH v2 1/5] dt-bindings: arm: airoha: add AN7589 chip SCU
Date: Tue,  1 Dec 2026 20:36:53 +0100
Message-Id: <20261201193657.3072138-2-john@phrozen.org>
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

Add the compatible for the AN7589 chip SCU. As on the EN7581 and AN7583
it carries the clock source and divider registers used by the SCU clock
controller.

Signed-off-by: John Crispin <john@phrozen.org>
---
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

base-commit: 536104a3ba8cae659daa734ccecf6c65707e1442
-- 
2.34.1


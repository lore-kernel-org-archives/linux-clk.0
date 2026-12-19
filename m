Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680053;
	b=FHzqLjwOCw6VhZFZfCapO6ErKCBWQs70BdjtT2+fyWvds6rfqDkq01WE2Nu6Q1OT9Ojx
	 19IqZK/ajfnw8G8ZOqcIdjhAdM7AQX/sQ0LUStaDwhVQtQOp1wxv2VTkF84m1xMT7Uw9H
	 bzyefXyF6tS3Y9Y2WP5rtY5u1hXDixAqBFThfG+GMMvc5T3XbWCxZKtNMQK1o1DlYbOjC
	 oK4sUnsYbfwxtQW9wyoWvt6byEPQnssD0fLdXgun8vRnCwsCkYHmSW36RLfySy9DZg4z+
	 eiB5TpH9WJlC80Z527TKZw/evew9TaQFf4S5bcc49DN9w7uZ59tHwJPBb0PgWt+BLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680053;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HYrLsSIufTknCe6lbde5oKqoF8irm+zzOxIb5UpHB5U=;
	b=3LJCzm2PijSFX/0peAsVljxyZs9CHSgoNr1j5AonBL4DG9EpYXklW/PZp/mfR6nED3H+
	 R/QrSOrFLud3TcjOenzNaR4ydDqDLE4ec6FpO8n2omPZkeQWD46RJimTZx/IKtb0pgx05
	 xmomrpDlqbYzJz9vPzNS1Qbs464r4EpTCWZJDLqi2Ub2e/NMIuj73p2FjcIGWrDe7DKqw
	 X98wE+CvXKPhIQo+/M7OgGVHYdsVryrrEg2xDew3qnK162KDI3I3ZRA8xaEdNIWs7oZVa
	 C2VUOitvpvUT0W6CInmuwm4Q3R4nT/THOAqDdro/E9hMe50TbxkxP4FGen42lk9Wmbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Kph0zzjw;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5806606A332;
	Sat, 19 Dec 2026 11:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5806606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Kph0zzjw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680165;
	bh=HYrLsSIufTknCe6lbde5oKqoF8irm+zzOxIb5UpHB5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Kph0zzjw9T+3zhORBKaHWy82kv64PQgJ1G0SZx5D/B7CKnLfJKmT5tyxwNKNmGJ/l
	 rIEMWP4o5Wougkv1caYZkJ81GDXiQSAChrMJUk43fWOtOqPVtFtrbGm3FkdAxmTJwg
	 RqIUFasn/Y2dHz5jkpaBURjF9CW/uc5tAN1jm2tOYydhuroZkiEPXhYpgiGsz18BBz
	 A+ULdjqr4eXs/zezCtDhSc9GWy6E1PNzRDq9MoLsd1aj52sgsyuaofvoFhDiJySNlh
	 3Q3dp3V70nqp85AZsngAlB6t9yPxsYcoit2RvolwppyMhq+9145Cji//aa3MsHIyow
	 L0fjv0L9k1DmA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 5/6] dt-bindings: dma: arm,dma-350: Document dma-channel-mask
Date: Sat, 19 Dec 2026 19:33:18 +0800
Message-ID: <20261219113319.2901444-6-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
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

Some DMA-350 integrations reserve channels for firmware or another
processor. Allow the standard dma-channel-mask property so firmware can
describe which channels Linux may use.

DMA-350 implements at most eight channels, so one 32-bit cell is enough;
limit the property to a single cell.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 Documentation/devicetree/bindings/dma/arm,dma-350.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml b/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
index eab3b31aeba7bd7ba62eecde47ddf916d4927d1e..59f3b59b47f5c262b565c6ad376e01e1d7de0527 100644
--- a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
+++ b/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
@@ -47,6 +47,9 @@ properties:
     description:
       Optional reset line, where the integration exposes one.
 
+  dma-channel-mask:
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.54.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583459;
	b=Qph6CdGZNWuzn514Ie3yyheodMB2CKEnn3EYQtKLkPm///bkiPrO98OnxUcmYvJoUUm0
	 UI+2dLkSU6IjVqyv4fgA1AMAh4rTChhGNCOIFGOPWpEKzNoJu/H1DKiQFqXM+QFMzNqAv
	 IATKh+yTq7zh7qKCEwkm/WukMtkkIg2OfjyOAQ84zjN3E/KMB0uUND4cl8EqilgTw5LzX
	 F5E7wVKkhqI1rdsMs4Kf2ezvwFwnHEkVr9qRQt41cRynfPLVFIW+xWRhllbWQIt2RRuaa
	 V8ggk3hJhxwdL0+P3+8MFl8qamDJKrC3bzMxX/9y8uYhMlOZoG4rFcZfs5q3AKBdu+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583459;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=;
	b=KeAh6jiZKPZi1pSwjbwwhkSkIgqidreDkQxE4xdp7XTIrXNIr9+e9l9fSsa7zkc4CNz+
	 wxbuhWcSmt6ktPT1u4KohtlRVhDNj67GOusEzudf9Rd5giUqDBdn9hlGTTGnOpN8eUpOZ
	 SMkKFoh18xEgW1Xd8V/POxp5R5pbMXZI5UQ8qnB12ECT5OLJM6QUlp5AuRHHaJB/6Iocx
	 R5tXF52D8hIdQLhCz3AJe+imvWQMAMd6kR7sGO1NQoL2NqBXAUxWG0BdBdKeO7ucoN8wY
	 CeGMd1Dxe2jR5Lr9wlLdLH6yuxaNyFMA3rp5iHVW2kWCvyWkmQUHmbThoDWm94hANCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=LRapwFCv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B844E60A2617;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B844E60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=LRapwFCv
ARC-Seal: i=1; a=rsa-sha256; t=1797583435; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=U+VF7Vh7u4mnt3oMBRH49dbPkdD1Jdrsp3dtphg4eLRbVvwyTBWHlGpTrT5lm/1sTaJbERFbV8k+0k+b52rNmaOLrJPxn7X2+N79WpqNhaySiATWcBaHFD0oI1FLmM30P12lRp0vFPdp5kW+f0SX+v54vHviimpwRrvc/bvZCI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797583435; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=; 
	b=JSaHA/bFsvXiOiPDMPzNwm5Kl1zjaxN9eRu+LJaxy6kLWWMc5wldH32U++/HXSxgYo4IaQy1Ui3mpX8Whw5nrAjfvbE2cbsVg8ga2/aLq3RU0QDhUExuI8DTpQDliToEDrAa+labTBc6StwZt8+3Sivkh/P6Irmi/w7OePqUJ1M=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=LRapwFCv6CnJkI3I5HT4oLJcIVD3pnM+iV5EHdS0+iZN4WDRTHYeYU8ArNMfWHxs6QExTXr1ABuF8jUcgexPLjmqvDLOBIder0ZEwVJrsBWJ66geBTlv/ePqVjk3eUJ96ZDwhTEnfYUBKlDNgLvNwfEaMk1ghgD1V5+YS0zUbmw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797583434428437.1978014012916;
	Fri, 18 Dec 2026 14:13:54 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 08:43:49 +0000
Subject: [PATCH v2 5/5] dt-bindings: clock: qcom: document the Camano TCSR
 Clock Controller
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-camano-clk-v2-5-7c392a88448d@inferno0230.in>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add bindings documentation for the Camano (e.g. SM7550) TCSR Clock
Controller. It is fully compatible with the one found on SM8550, so use
that as fallback.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
index f199655790da..a9073443074c 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
@@ -42,6 +42,11 @@ properties:
               - qcom,maili-tcsrcc
           - const: qcom,hawi-tcsrcc
           - const: syscon
+      - items:
+          - enum:
+              - qcom,camano-tcsr
+          - const: qcom,sm8550-tcsr
+          - const: syscon
 
   clocks:
     items:

-- 
2.56.1


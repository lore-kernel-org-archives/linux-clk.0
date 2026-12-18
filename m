Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583458;
	b=N8wm2r+pxQcN8Nsdsf8R9mhM57ANu9yJhfibFHWwMjMH1iIvkozc5mAwjI9K3WBQPlRl
	 M03iLHNMj2pu8H58+cNA4M+xyIkiH58rtOiO4foRXQThnHb5tQ0Y9VZbRkqPyPfUpx7Uc
	 D+Pmurl6jWgQTRhg+VQkQwdGCGkgnvL+YNbbHBuoRDpF9DVYcqItztLY5zGsqO/cQ+7Ij
	 Mgl2MSE+p1FhqqC/bCtuDpMZDGgYBAkJ/tMj3d4k7x4Eh+ileu6tncjBH7z7xH9r7B4xK
	 vG9MNW1ko+SsKA4OzDgZ3WlVNX62/oggvzG+8lzc9Lnt4DXpjbrw0fG19s5yNMQXs6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583458;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=;
	b=Qyk+fGfQqk7AHrM9RPSViQ8WMPOeLk2bDTs5DubALxxTM3h0/bGt49FPG+8VyB4G29QR
	 58o+wv7sVuBU4tjoPZA2wL5xolVnWVDvvD3C0FQ5Sg3LLTCxjujz1mV+phBBuiAH/A4zC
	 g4ISAa9/892GMWCJ1b6wvLe8QPw8eJq+5hJBfT37dIfH1PB9mPcNhyIUNrPdjWuZWhUB6
	 Bls13YsWG7Zq3S2aekPKOXBNZfi/eDniL40lwyroKXIbFHE43EGBOQ60cneX23fSiTXb3
	 XviyWzQtNqpXJrNUL/zMt59s0b4e61sJ6YwCHO/GrsZUx66zCoCaidb9sYNHQglLLNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dQnGHYMk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170AD60A2601;
	Fri, 18 Dec 2026 08:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170AD60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dQnGHYMk
ARC-Seal: i=1; a=rsa-sha256; t=1797583435; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=NIh/Mn5GUBTRfDBYh2U5ee78lGFl5a3MsK4QNzlgN0aL6zFElZvNjrFigWAiUjJH2SPjnFGckgOYMDw96ZPJLFRhiMVreeD9UuhcNo02uKTXA31PBon3opR0ZUk9p0S0y+NV0uWJMectigG3+X28DQPOthgh5psIwMFKlb3pURU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797583435; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=; 
	b=IQXqTM1bArtwWbsISW6aNLNpTKKDgPin4xatHH4VCQLS6snRMtMeNfa/1xZrd3+JWGdavxZzqWJ0cbUDvULoitd5IrK9kgVd78btbWOEjJKjYvfHFvOTl5eEDfKynOU15LGT6Hr/RTiYjnazotHN3YP14s64f+q4LsCy5x+SaNg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dQnGHYMkhmi1w7WwTpaZ7m+NHjUWd1at+QxmA5TqRDfa44KPmW1hTdri2pi4s0FdM9z1nEzTJFBOgFnv9hAKIYiOP/cnTdI5A7vY5Ro1Q/upNvKoeMyRtDyCT4/xm8Kf2zHkMR4MMM/XdWo66p5pmvYNyn+N5EkHkOEtiV3RlRM=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797583433006829.6058580279014;
	Fri, 18 Dec 2026 14:13:53 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 08:43:47 +0000
Subject: [PATCH v2 3/5] dt-bindings: clock: qcom: Document the Camano RPMH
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
Message-Id: <20261218-camano-clk-v2-3-7c392a88448d@inferno0230.in>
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

Add bindings documentation for the Camano (e.g. SM7550) RPMH Clock
Controller.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
index 43e6aa56ca4e..25b3c3d464da 100644
--- a/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,rpmhcc.yaml
@@ -18,6 +18,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,camano-rpmh-clk
           - qcom,eliza-rpmh-clk
           - qcom,glymur-rpmh-clk
           - qcom,halliday-rpmh-clk

-- 
2.56.1


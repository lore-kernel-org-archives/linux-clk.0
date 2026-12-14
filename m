Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232676;
	b=sv0JAfsFTgrI+ZC/aT9t92F0c45DT9C4F13/afAlWXCozS7tza1RhnyX2vTkIMc6pEnY
	 BbPv3YesR1DDKR22oYUzKkTgWD4jbtBzV9JByNUpPv+SRqmitNVqSGivAVkXbAQJNVhTx
	 IwtdINuxKxmWB5Z/0KUW4Mtx8Il+m7kSalSV/ssAqC7j2xBOQblpy8EP/Vl+aL7FjDT0j
	 qrU78gNWCkyQ/XPRYXanZxmZqDf9JXl6NIdjuj5s8M3GZpHT1d5VzC6wpaZrCnuY+By2M
	 KsaYZXXkRp5xc6F6bMf0Bzy0pdaZtCk99rpGvLzg+xl7Omni/z4zWZpIoiZodC/jH1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232676;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=;
	b=cqcnF7OglW87E8sjiotPEGCioWHiN9sT7JJd3zlJie7xgpj7q4RiUljLTDkkc6YDK6Q7
	 CDMrw1dhS7MbkIhEeVg+rKz4N8PrTk6L8iLdkTaUV9C1Jm5H7thtTXgs0sG9S73yMeYxq
	 +LbUYU98hRQ57wRNDle3AWRt8Q+bK1uEG122VGT6NdLVd+pcVv/NTVwnNZd86Zzenqgak
	 3nQSGhGIrStyHgdvQ5cJb8LZOfnetd1OOnn8Z9W8l4Z3trtuaqwNi1ZOTwIg1vEhKjz1n
	 WkO2Yr+f+qdqKkUCr2xNX7FkEInj3qpJM8ZCEIV0tl7+LFfcevIPYwFKM3UUxCXvXRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IEv3us+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D73606A329;
	Mon, 14 Dec 2026 07:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D73606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=IEv3us+5
ARC-Seal: i=1; a=rsa-sha256; t=1797232652; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=YhsLa2bnLh/9rhFVPZZ9dGdGPXLFaydpNEuNX7wE4/3Tf9nuju198oIUdfls11PBTS2Jr5Ra3iHkExiQlsVAsOIvfUx/pZNer7gBCpi2uwy15itbOoYgIV+m1F/vq2XFEuhUfPzRrOALv0azTq9wLKNdrl7pN7zDcYRmxa2soUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232652; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=; 
	b=WJDfbXegxmazeJNAS9O/64CS/RWZkA8cZn34ghiV12WhBMUArseczP8TqihePnwsjiNBkLmSefwSAAE0QavgRnryFRaKentW6FqOXAgTwwqAh3rAo21HVX/n+a6PRqLBQqXeiSreF2+xuxoxffJspqNG2x5L1gB5tUx61RHI9Y8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=IEv3us+52ad9rTGdgex+sVGjcnYhuNellNtl79C4K+XF1xQDEuyOEGs/VZA7m8wT47/eeQgkEVq7Wk+6KqLGVhEVdSIjdBFRh+qXpsLHF4GKPH9LBn+ZC8zvDS3Yh6RiezmeD39IArtDNm5Fw+tW8iQsdQpqOfQONgSV8vPfwP4=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=nvkJ420YWt8hE5iE2nQd5XJweaClp1YpqzOwWLUg6cc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232650976730.5358158151447;
	Mon, 14 Dec 2026 12:47:30 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:17:21 +0000
Subject: [PATCH 3/5] dt-bindings: clock: qcom: Document the Camano RPMH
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
Message-Id: <20261214-camano-clk-v1-3-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
In-Reply-To: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910918;
	b=ZB9ZR8/ww5LLVX5tbQQ54fjuv1sYwG1PrpWX4/y1X1cUHbfG4M0w5FJAoI7SUYT5jo2Y
	 p6X6ACvON28oYkVdusB4QKScI4N6xWK4eCsWjePT7MujmuGPbzSbrnd1QMyZKw3C603q6
	 0vZKjAnyEgVfOKWe9ki9CVKODxvjhKIyTcecxU8lRsSRgwo/g/nkKW6MLoMw98Gp32vlK
	 kKO2/opAFyv5up+LjS3hwyfLzDCA/8L+rrESmti+kVfChTgyNl/BPEYZmyxlgKOqNf1c2
	 FgxeL879oRHM/Zog3+JGS3jEjtYQR6ivwGI9CShonNjub/0vCc0KJuNB2cqxudVjztQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910918;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=U3dMdKv3IiISN9VjazxtwDN8idbmwyRza+DeLCj6rhQ=;
	b=gzfoUbXnBr5gxfSWcoe8CU0mM3348FgVYqzRrkzdsjp0INen17fefD9O0yp/7tpEtZhH
	 AvLArY/3+48F/ZeKNQv4dzljFy5w+r/MGNh0nqfLB8VPmM3UmtEbaisYdiWkyrKugMtEv
	 R7F460A7ENYWilPMq+Eeg45mOrH52BuonsCljQGnkh4DycNrq71iBU6HD9PJrnLqs+GVI
	 BkPbOs9WTG58F3HrR4qh0M4bTi6YGXxhtozyFRjyCRHHXzwfz1goQmSF20jZjLaNYA0xZ
	 HlS8on7l5QymUxSh6gOSPnGXnFMuuQRp3z7UZ341MPlpd2gUb0QBvfGZre37G56971g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ZAgoQLbv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61621606A334;
	Tue, 22 Dec 2026 03:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61621606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ZAgoQLbv
ARC-Seal: i=1; a=rsa-sha256; t=1797910882; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=BJ9tytnt8fnMajwnUzqZyWlTNVB+3H3g6ds5915O2A7a31yYlD0yxCo5ya95VuUwvh8s8R0XkyA1qajlyRLxsjKHr56Eig9xZgcwxHB63PTUu1o8wyJKVJmcxxwPAfmXUdBuOlEdeniJYUCIfL1VvLfqntVjDVxKtQOw+HPHS1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797910882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=U3dMdKv3IiISN9VjazxtwDN8idbmwyRza+DeLCj6rhQ=; 
	b=QzXtcDR9DmulfF2wUNH+pQ0RK7D2gH3ePfddyCpbSlA0i3DKnR23X6gUqKVmwng0VQlX5j8RrxTrFLYkBnpPU+KFxLHYnFsDYWk4BkWnQWP4/mi92VYSZQ9bQspQ80MNABeL+yd/QtY0HHm2q0wAlsbJQZy/VyqhDPpX0J5N4zE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=ZAgoQLbvV7sUyQVu7aKH86oImHwnilVqkifFiJ0ZyiggGAXUl66WKHnz91zj9rvjHIbTmq8SIFeUvaKb2eEe3Cy8aFuLeTL54hmip/vN5FsdkA73JFcTsf+sVCiJjgnWke7JGGGTA57ks3MvmhTYQ0kreXwc90C/iFFKdQNha0E=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=U3dMdKv3IiISN9VjazxtwDN8idbmwyRza+DeLCj6rhQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797910881617605.696805873076;
	Tue, 22 Dec 2026 09:11:21 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:41:08 +0000
Subject: [PATCH v3 5/5] dt-bindings: clock: qcom: document the Camano TCSR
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
Message-Id: <20261222-camano-clk-v3-5-da92da0af85d@inferno0230.in>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
In-Reply-To: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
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
index f199655790da..56f663379fa8 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-tcsr.yaml
@@ -42,6 +42,11 @@ properties:
               - qcom,maili-tcsrcc
           - const: qcom,hawi-tcsrcc
           - const: syscon
+      - items:
+          - enum:
+              - qcom,camano-tcsrcc
+          - const: qcom,sm8550-tcsr
+          - const: syscon
 
   clocks:
     items:

-- 
2.56.1


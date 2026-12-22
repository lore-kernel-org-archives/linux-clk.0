Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910918;
	b=IzVyjt/eKoWZO0eZhnCqC+rclCH6/1OtDtBTvBxgbRsxxwMac4GV3saTR0fDObMgw/HX
	 NFokPAEzHxs2zGrEOnJ2nk1bfXdAyZTpLc0EVYNr1XO4XDTpEn6+CII9KkXQ734HI1eSM
	 41H/Hprvak09qC10J1z6Ep3PvzycTdpcz2fVNgTt9NqPOnE4xR52gX89olOA7x6SX0FCz
	 V03mM7m8BWRuMzfDJ4JazH4IlfJ6X9jW4+QdlzvN/TqLN2U8+XE4TEfiPm6OvnXwQOEGa
	 qrJzi5eQK2ILg31pZomTylw6KlwxRoDWMaCsRr+k1jzYk8La4jAsWHYdMTDS3fQrevA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910918;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=GzEscMZtzIpzIPbGPGUS8LWymVT9u3XYRdQAfjrtokM=;
	b=LWO8TsHKotuEbJF6MFfvFJLfOwr0SLIM0JmaHkrLH/x1nS2pO9376P3FI44XXcLpqvy3
	 HzkiORSM09+/6XzXfVloEsRHduSc2SNjkSk4wjNHtMGKhLrAzzmFWCs1u4MZvu1Q4zTnl
	 Vj5HNhyEWlPt4ohjjf/rOpLI85qrOj9fDdBvv/Bdh42wYZib0XVSf8dQxNQKuzSSyRuhl
	 uJj62ufN4tvX5a+eQ9pEEonT5xO1ljcrlRS1dHCO37jXO+HQx5w5fcLZUid09IXO4l72c
	 iLJ0Qs/SJynsMr4UuGhEK2cIMg6qpUxPt/+1P9A9cdRjbgbEe79sWJzPB7AJPQLr/cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CvIw9We9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673AE606A338;
	Tue, 22 Dec 2026 03:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673AE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=CvIw9We9
ARC-Seal: i=1; a=rsa-sha256; t=1797910882; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=JZr/5/hMphtm869NzfsW76M/SLo2KLYlIAaYkkVYH3hdXbZKcGcupWEeyAbjroYUHQ2XAfF15ZiS4/hMVnRMDo9Hk32kvhXRorVldEavVhNwU++tpKPR0wo27rBhlH38W4DxpjlnayHf8WMSCEUjpVhLU2ffiGJiwCmVnL6QGDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797910882; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GzEscMZtzIpzIPbGPGUS8LWymVT9u3XYRdQAfjrtokM=; 
	b=QJihShldHgweZ0p4chslQ/sF85WojZD6taqqWu8OTR57GEn5kebl4JpSmlqrDL8LOAtR7P1kROvASbprWNAoIeOyvmN0+P6g2NCEQGnmhEmWJxSlWgn+eWqhnVTc/PD0Pwqcyg6Stc1GmYpLULT5XYu45VBn3cQinfp4tPVYtJk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=CvIw9We97v0OritX6mvVpQULv5RZ5jmT0dShzLAj7xx3PDTXM72G+TIzLNFYpCwm0mCiu+TzgYuMrDZikMXtBy0kGdqdsqMjunqXB9fT3/xo3TeI7zrQUlhnqiMIEHWxaEoDJdcN9X0WndwdLjPceam2uvMhH3XQitPiTnho8zQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=GzEscMZtzIpzIPbGPGUS8LWymVT9u3XYRdQAfjrtokM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797910880229606.1546098628752;
	Tue, 22 Dec 2026 09:11:20 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:41:06 +0000
Subject: [PATCH v3 3/5] dt-bindings: clock: qcom: Document the Camano RPMH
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
Message-Id: <20261222-camano-clk-v3-3-da92da0af85d@inferno0230.in>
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
 Aditya Choudhury <mail@inferno0230.in>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add bindings documentation for the Camano (e.g. SM7550) RPMH Clock
Controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232680;
	b=NOIzWrVXBG8XYjxE4e1NGJGbyn8Oy7G9gvhLo0ESPTRTz6Iyvfsoml9nsvBHcK/57qmw
	 Wgrtn6CT/9S3AlP5Rev3I8F6BzlTuVwCRffZw5X3lGoo+FT2CBbc7ZyBNiR4XNgj27D1f
	 Uy8HrERlS9aK6zFEYylN9DmkQP2Ai+eA+Q21MlOuEb6kSAmkF5SuCWISpWSKQzW59cxg5
	 WHfEYCDEkrlgwht1IclhuXmkxnfS2gEqS4l1vDBhbUH/agIQEqjfmXrL/0CxD02/ksLLB
	 3r5Fet6vrrrR19gAAOu2/dx/nGaZGVkzMuFpRnydx8R5XkPZCBYz87bpMbgZsON3MHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232680;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=;
	b=rXrfUxg8XByQw0HH+Aq/3WqCvwOtCcnvaT3ij6oAhHw90cEUD15Oc7BAbw0wAyQF1nXk
	 1vd/Zzh7jQ59XXhtPfyna8qVsWQ+JmfIMYjOXXrEWMGxeXXwStdkxshGymyee63gslKdP
	 qMCPMtJKi+MOxvxqKgEnsUy5/Kb6I4q/duZDZ5O0lIbf+3Re3bNM0obsK7AagyUYfIduM
	 bJCs6Dfoqoh3f6ICnhZz1RmAqEDx+/JAfWo9n+KwsDB9gyX7omYJVNwUjVGhjLpSFOr1N
	 Giuc7w67ff6ccl4krYwpKijb7MDdBK+4sqmSo7vc42pxzMPcME0bHbq/z2biDpRJrHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VeJrGFXU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BE7606A68D;
	Mon, 14 Dec 2026 07:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BE7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VeJrGFXU
ARC-Seal: i=1; a=rsa-sha256; t=1797232654; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=A20XwIttQ313Er8ogaqaTYzTYHmbynBOlduuCmBcojZegjULkkVtIpdFnoWnRlDt4Tuu/0X7UWe8l/H9MDnYk5uTtooa2TW9FX8noVhXJwzDJrXHBRQuygCAlLidvKircBOnrxoYe5rwKjIKRuz/cdbi4AhTbTihxMcnLO7N2+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232654; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=; 
	b=D7Wh98AAmTUCvL4hfeSgCCgLCun9oyrQ3FzjpYADthnCNxZuf7pNynmZZTlByoR0+h7zbHyVUzogd5jgGUh3GMzor0fUe9QIW/66Wd8cnIkyZ/zb9nxaxU5XeeB05m1X8LwkdvzXZz9axQiR8rMN1G6eyq8/jlDDmXXa9siQC8w=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=VeJrGFXUt5QgDB1EeDvztuCZ6oCIqRsHpK83uUpXL15PTgd9XNt4R2jUzUL+uJ9geeWnncyp6OS9Guo2HQalS+mvOhwrAcsjg//WHnAcur4tow5D5XgXkbyRhvlW/9AQdVQsNNwy+QHJV6yUjmpDLkBi8VMa0aJEb7+0EXU0zt4=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=qHXXX1+6ROfc68ECtOYLCspv7dkLh8Qu20qood6D2Yk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232652420872.9401876893132;
	Mon, 14 Dec 2026 12:47:32 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:17:23 +0000
Subject: [PATCH 5/5] dt-bindings: clock: qcom: document the Camano TCSR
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
Message-Id: <20261214-camano-clk-v1-5-46819cc1f5fb@inferno0230.in>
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


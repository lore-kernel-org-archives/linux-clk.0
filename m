Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583456;
	b=lIqSFUcHvwHusifmoZXHjN1N/4KBdqvyeaLhhd9Qwov/BJQ2BIvv2QwovCpsfTFBREFb
	 d9QAKi5VeVaASO1vtUpoS3Fbmwc5C/FQHczDIevw74ikRtS15/Zfb5Xvy+wslbHce2NAo
	 E27PIUh6IrDDF1qRqX+K1SX3BIH5himlZ7rf0lKXiBpPXMD2SSjtOX/Jadi4lOo6XFZQx
	 B1M2ecA/XpOjCcpiakdRBY+JzrGZ5SDCJRPJxJyp0NPSsVk+nsfRnGLT0i3GVj8UJo+Oh
	 DWPSXpqzW0nV0SsBSYavn99h9us2xISRw4HfMvlMNsvVfwPxIgvmi+t+FfCTdUp92Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583456;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=SCQvgvb3EDmJ88LQ05mGF8kX4TaNtjjW5JqEB2NU12Y=;
	b=DTrq+2YnjHxfgq8GXyADzxsPCZOi3qB12VY6/brGOQuxRlNzU5FnHeilToVZxTemI3BJ
	 G+fIpbi5mZRuNYUU8WNOZtlC4ncIg0IsWPgZG7/mC8FvurTXuEWupWHRV6ODT5F3lQvbj
	 2jSW2MVMJjOmIo0Ih5HFBGr9DZaNLumYKdW/K6yG1Q8RZkuI1l/H96LvueuV3wgBbzKAB
	 0/oPkEL10lk4yutfS1jilfsqOtPoINe3RJO43OPXEg+6d21FKFzK0UULw5WZK+cvM3VzU
	 4DqkzVOuzNG2BSadt4FCaUMWPkZLRQNC+C4N7HGzyNUPulkc0m2E1Uhb1L+K8yRIqDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=AlCtoBDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE87606A33D;
	Fri, 18 Dec 2026 08:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE87606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=AlCtoBDO
ARC-Seal: i=1; a=rsa-sha256; t=1797583431; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=SCa++kqO2jYwPzHkeDVq9pRmKM0Vi52qR0eZvZMJ5P0/jhlnxxsDm0mZ7V03/Fz3iY86BwuBMSW7YN2FVqTFIOjjgSjMonDlsHhruiU5v2e1Wa6d61RN3nQXnXZPvrHio/BPcs2snBrzB2YtLXtZmlgHnKE70vccqYusibyOuoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797583431; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SCQvgvb3EDmJ88LQ05mGF8kX4TaNtjjW5JqEB2NU12Y=; 
	b=JhLMBs+810L0BwpoMJ178FRW/szomll0ynmDqWgtfvouRwJHPL3y01UD9/f54lGRTqpbLQfHZqRzeI6c/3B/EGJSA4/6qscllsq5jIaZMcVy4fNGamSZScSaAth1zWjG3dg7FRuvZHbgAEKZyL74V6ePfBEvsf5n6CZoIi2/IYg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=AlCtoBDODF/4NeiIjdCj3nO1f+mtc5A0IeSv+vqfOLdWl1I+zyW5fie4r/5feUXSSniUgQsiYlydbB+RSBJ9DyV72S2BlS8JUkSfIa7mFuVjV1WS/kjVgGoyBDcYH9PAklBPnIuDXHZx4QNILIlk6bpSzr7+ck8Un7bcRuSWsJU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=SCQvgvb3EDmJ88LQ05mGF8kX4TaNtjjW5JqEB2NU12Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797583430595183.8822511194221;
	Fri, 18 Dec 2026 14:13:50 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
Date: Fri, 18 Dec 2026 08:43:44 +0000
Message-Id: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2prOCERd+R+GBQxTGR+taZFoC
 P8u4NblSc49d4QkUSXBMRshyqBJg5+BNhlwV/uLGG1nBrJUImFuuH7UPhi+3wzbomlLSwUjwTx
 4RnH6XmPn6sfp1VyF+6WwGJ2mPsTP+jbg4v0ND2isycs9HpjRFa45qXcSfbC0s1v1UE3T9AVxQ
 GuJuwAAAA==
X-Change-ID: 20261214-camano-clk-c05bd6025c12
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the Global Clock Controller binding and driver, the RPMh clock
controller compatible and driver data, and the TCSR clock controller
compatible (SM8550 fallback) for the Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v2:
- Document the GCC in the SM8550 schema instead of a new one, the
  resources are the same (Sashiko)
- Use clk_regmap_phy_mux for the PCIe pipe clocks, as on SM8550
  (Sashiko)
- Clear GDSC_SLEEP_ENA_VOTE at probe, as on SM8550 (Sashiko)
- Add the 1 ms delay to the video AXI resets, as on SM8550 (Sashiko)
- Pick up Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in

---
Aditya Choudhury (5):
      dt-bindings: clock: qcom: document the Camano Global Clock Controller
      clk: qcom: Add Global Clock controller (GCC) driver for Camano
      dt-bindings: clock: qcom: Document the Camano RPMH Clock Controller
      clk: qcom: rpmh: Add support for RPMH clocks on Camano
      dt-bindings: clock: qcom: document the Camano TCSR Clock Controller

 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 .../devicetree/bindings/clock/qcom,sm8550-gcc.yaml |    8 +-
 .../bindings/clock/qcom,sm8550-tcsr.yaml           |    5 +
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clk-rpmh.c                        |   22 +
 drivers/clk/qcom/gcc-camano.c                      | 3276 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,camano-gcc.h        |  222 ++
 8 files changed, 3543 insertions(+), 2 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-clk-c05bd6025c12

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>


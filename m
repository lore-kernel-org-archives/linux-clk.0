Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910918;
	b=KJPqkrtSenmorSxkx2a9tzrjPsmwEg2U1ob9mrNMVXYeKtYnxt6hdC++I3OcCjo4sxrK
	 OGBGnieRyZ6PXMkqvr/5pHVndpweRX4FyJnnIVlMiqVN+q/vQkKslc1jwh5YqLvXyj5u6
	 BAe67MzYKeHBHgPfyw5COdUZyApHrnhMxquW5FNn/9WtC0XN5b0pLWGwJxYjzA66cWrsg
	 jhSaOVYzOYL/BmsOJTDyvFGFo6X18eOP+609QCwl8q/GUgANRSQIaMaunxL1yS/lf2sMX
	 A7eB0c9ux9WvTBSwvPv5RlXJ+35KZercheFG50tZsG+uxOHOLXLlPT32H/083Jg5GcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910918;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=sjCImGrqbiJ1Ix3LXLOxkLRO1diocdMadVawqnCbIvM=;
	b=ovuW1hKWYowAlu5kvreDEz/GCXv+CXesxVdK336IsXNa+912Gm4JUpcmkCuHcCPjKubn
	 EtBkOLx2xn/jLr2RbiNFvwtyo2OwvXuwIO24dE2TiAtBXnH4LiH6P4pq3qmIlT6pFi3Xt
	 00xqQXxT+7KfjS41FU2fKUMvX6SyTeL8Rba+EwbYTrbvPFXau3Hx2YjcPVcZDac1kvAWw
	 fIRrUOlnphQVINTWWokXETVr2vYWZrRq2vEQvCk0jClRk5YpsOxovf/tpzoN49B4auAbt
	 GCO2/BH8tQxDpVbnGNP/YGqfMK4rndeCR8UQu1Q6l1rXlJS8+arD3JEJ2hx2L47mq3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BnvcIOkF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1851606A339;
	Tue, 22 Dec 2026 03:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1851606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BnvcIOkF
ARC-Seal: i=1; a=rsa-sha256; t=1797910880; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=NIYikivWWbOGhiB7Ugn//SUTXCx53GyNRePswR7HAzVtOfpvLfC+lpDxqIcgZ87ot6dQv0xIgmB6DsRrFakRvG77xd4nmzrQsRVaNh4X0zrcDaOL6HFKYP+ObIJQhxD0S68v5wpyyQEO36IwJQe7x4GFVlZDuHHxw7p6YiZr4RM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797910880; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=sjCImGrqbiJ1Ix3LXLOxkLRO1diocdMadVawqnCbIvM=; 
	b=bf7jDr0BZRA+x/cJ9jlUtWWSzhNzZqFBmL62EeEL6a6t4RDNmSIUU/qrv0+US3WYPYWVI/diy75K7LtkDXT/4nBXu4Ma+N6gbOWlMon+aDxADVJQtQOnzF6hdsoJcZVd+j+YXziNUKUaSj9P2uhMpq7tKrK9RVH8y4kKhzyKToI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=BnvcIOkFNO2GREV6WzSZ5Sj+jzz2vzrqmdxo6nleWSD1DcZdu9QhHBkuRUOm5FeQDurIw1qjD20Rx452Y9qXIXyOqyW/S8ARPRIFvwrZ4ywg3gle2yE7WYru8meYJqf8ytbpK1FcRXvni4NwztqQ8XwK/K7KfiEZ2EsvoOPQmxM=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=sjCImGrqbiJ1Ix3LXLOxkLRO1diocdMadVawqnCbIvM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797910877703357.81587430455124;
	Tue, 22 Dec 2026 09:11:17 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v3 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
Date: Tue, 22 Dec 2026 03:41:03 +0000
Message-Id: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw7CIBQFf6VhLQZuaaWu/A/jgt6CxQcYqETT9
 N8tdaPR5SRn5owk6mB1JNtiJEEnG613M5SrgmCv3FFT281MgEHNgQuK6qqcp3g5U2RV29UMKuR
 AZuEWtLGPJbY/vDne25PGIRfyordx8OG5vCWed3/DiVNGRS15g8hNZdqddUYH5xmUbG0dyfUEn
 7788mH2N1g2oKQUQnY//jRNLxZ/g9L7AAAA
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Andrei-Lucian Bogza <andreilucianbogza@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the Global Clock Controller binding and driver, the RPMh clock
controller compatible and driver data, and the TCSR clock controller
compatible (SM8550 fallback) for the Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v3:
- Use the qcom,camano-tcsrcc compatible (Krzysztof)
- Drop the line about the PCIe GDSCs not being verified from the GCC
  commit message, Abel checked the values (Abel)
- Pick up Reviewed-by and Tested-by tags
- Link to v2: https://patch.msgid.link/20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in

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
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261214-camano-clk-c05bd6025c12

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>


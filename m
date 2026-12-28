Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436802;
	b=T10m6EVxzJh5VxpXx0iAQq83EaFWguhI9tEUfKQR3cPAQYFLl9D31hBrT4/xXMdLieeH
	 CnUg89eR1vCNjrxwApLOZZIsNULrLBHmAMzMZmU59j7hJuXIv+nBT92DXVb7AQ2S/syz4
	 0RIz+OGgTy1hO1su422lpZFdlck5jCHjxstHqeTKQRkICYHd8VYrxtdMyoahaQtRJ2igi
	 FjY0jRknjjbwdF8SLsFdrnVnaN50BYjc0qsJ/5/bIsVvpEleWwlCDjxlzPPLeoUHNgT03
	 wtwEQrkE545y4FuX4bULriG0it3THQ4x3TtWP9bhk+P82M+011dzzwAwwu9wirXbunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436802;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=95cXpajll66PMVhaMWir985qs1/Ff6D4NzcIG/N1cRA=;
	b=vNKZkVuiqOebS8Lm49wir4ourQyWah5HsSygkMDY3wJPnuXfFfhFMbvTHE+3mQm7WQxM
	 dNOhDmNgNjn+DpYl4MKUXaZnyBZSGsuqkgQXcEJbjQVfSr6FL1Rj9lFLCVgh13cxp6j64
	 sdAAtlvd72+vqjQ7lomWwtLdyuMkvP2kVyYMvSxPYmK8VT5snhkpO7ZOWAbE05UP9EAb1
	 0h12ylUxVux2GQgo8Y/uRuAKxesWk/nXVtS/4J1Jb+aKzNfpUbqJcdBZZIRz7TLvdDTaj
	 LteMlv5CWhAVCAfB4YMBEp/CeV8IpFPk5kDX4GOpD0JBuqX488wTCaSq9hqng5Tkfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADA52606A31F;
	Mon, 28 Dec 2026 05:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 230BE818;
	Mon, 28 Dec 2026 11:16:35 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Subject: [PATCH 0/4] Add Qualcomm Netrani clock support
Date: Mon, 28 Dec 2026 13:44:54 +0800
Message-Id: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWUtSBnHRqzQu6HTQaQ1tgBqTh
 rsXdfkW/x+QOQln6NUBid+SZY0N5qKAnj4+WMvUDNjhzSCijlySj6LptdKiry446wzZYA20Zks
 c5PP7Dfe/8z7OTOU7gVpP/bFxNnEAAAA=
X-Change-ID: 20261222-netrani-clock-45f5351c3f31
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Dra <oss@bydra.dev>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, SignKirigami <prcups@krgm.moe>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1236; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=qEmsFgN+h0UpzEmYWP4DDD3YG60EZCzEVI7ujtX9SUo=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrMfdpFjzpRgvEcHPFU3XJfRnCfOovL5wopfRzV
 GJ2C25cqdCJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazH3aRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmNRmQv/S0D6VVrZazGKQ2+wWwS8iNmHboeqo8K
 m4w59CtjonXWMwCnexjw6pwdN0/UDUnUQiUhKcweSSpgPCgeBXy7RfBt4yKB3tP3yJNNF98J1K5
 fSh39/OoQ7u+v8vc04PUi22DcsDyqgOXxiNhbcqr7AROlLuHsHr45Yx1RfNzlmDJEjmg/7w/vja
 YQnObRzk4T1KgaAZsoHi/DaeA9D7QSyuu+paJvC8ZHvDYEUUCIBls01syGNOsGwyC/RinC/CHP7
 1qcOE1W2li9DFasQXKP1xewcmE0zdiCrjF9cdWob4qFc/us4OApLvQQdPGGXw7l/8Iva/LTCkVG
 z/UyyqT9zCqp9lxmmOMSsGiytCJV+9z2SuWMVpYigvuUE94n0qwZYuY/rHJQsqY0nKvuvCvRUi+
 2l7Xz/PFIDBO+5ABNbLS/4iaBk6I+yj0qtLqz4t83I4azOi4X30zGUjGrrpEmPtW2s9ZLGkWpQz
 Gl0Nm3xSmu2WfU5bGWaLwaM1VPW/YDL
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Netrani (SM7435) needs RPMh clocks before its GCC and peripherals can
be brought up. This series adds the Netrani RPMh binding and resource
table, the GCC binding and the GCC driver.

The RPMh resource table follows the Motorola Parrot downstream mapping,
and tested on Motorola portov.

Signed-off-by: SignKirigami <prcups@krgm.moe>
---
SignKirigami (4):
      dt-bindings: clock: Add Qualcomm Netrani GCC
      clk: qcom: Add the Netrani global clock controller
      dt-bindings: clock: Add Netrani RPMh clocks
      clk: qcom: rpmh: Add Netrani clock resources

 .../bindings/clock/qcom,netrani-gcc.yaml           |   85 +
 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 drivers/clk/qcom/Kconfig                           |   11 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clk-rpmh.c                        |   22 +
 drivers/clk/qcom/gcc-netrani.c                     | 2785 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,netrani-gcc.h       |  185 ++
 7 files changed, 3090 insertions(+)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261222-netrani-clock-45f5351c3f31

Best regards,
--  
SignKirigami <prcups@krgm.moe>


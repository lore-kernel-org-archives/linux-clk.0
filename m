Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893131;
	b=q6h+l1yFXpoRrTMQxZA9P3BFY4z9PaiU6JKpH2A4OojtQ2V01EG8vCQkbR7WfuUIyJpQ
	 EjvC69VEF7OKDreQsw6PfpSgzlas8mQujDw+Vw9+ju/ugqxMuAfWnaTYfawADg1cqsxCh
	 GaJVNhAv+kAunnwadRaV0zhfj/4h9TzLEp11NivLqOwEMKdtqWzWhYKzPfnlDytBX3kp/
	 d+QpvxlDzkB9RzmldI2LoNG/wjAaYvQHbTK5gG0rR2NJ/ZYcAPKr1J1pWbQVlRwaU9dhq
	 MZR2QaD2NiXRg2juav9ea+71nF+GkGdYsuXqM4UiaM6kqviboBsTAaClIZfrgCpilbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
	b=S6nxpq29Ft5PaJruXMNJmVV9t6JHjdNLMc6sWj9GB5HSLrUbtrQXzJwDqwWeTIAM7fe5
	 vRMLM2siFP0sLTySRgfBlTE5VDOsrohR+N7ZuCn/nsTPwovVsdPrcGyX2vKF2hW1dcLSn
	 2qomuDVT/S24D3di6OVqEXUjpcCdvAK2+xeXcmf+ZhCKELEOnfLeQUPXX75f4VBSDg2f4
	 jEunHbnaUaGlF85q8Lwbf+3qnycyjhic4KPczoya7JUeyZIVe3G63PVcGhHbOeL1gI/OM
	 cw3ID3xZqY+h5gEe6Isf68pizjzWCCqQ+AecwkZAoVAAb7qqdAkE3QYz7T9KHHQYDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8iZEBvs;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE01E606A32F
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 08:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE01E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8iZEBvs
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so287037f8f.3
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796893129; x=1797497929; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
        b=J8iZEBvsiYAxLSTd7AioJhNG35RSZK+aG5lSAhbLKP4+5uBCiOd6DK2FpnMvNckCmh
         F/kWDMMK4STzHgccZs8yPudG+igdoiN0A1N9zrMxYfV/hhsKOh9K9mQguBbKa9OjDkjA
         +5R4O16Jzl2ZLzFCqpgG8DeijdJKVNnNv0PSsohtqrwwsa9eVISPksmH5c6r8Gid6iCR
         R90MPFJPWHg4Y3v3GnNpWCw7zP55hXexzGEJKgr4UJronCVPflobgzI+2U5Ovc3vPWmv
         kR0T/MZFmLHYUsPlCkWVIXY4XoDlK4i2LInjYjQJ23pAeu/T5XGBZ8iN03ocRZkPZN3w
         SuVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893129; x=1797497929;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
        b=YoLbTrw0F2zT6ag4ZgYOLKxWD5I7hn8U2CK7GNrqRCCBkF5yy5c39bNwMIG5Ehz0qt
         C1DJNRPQ6oUXLsAQhDSmvh04qrrFEfwpMpmbjw88iQQHurcLcRrKx0L/heOsiIiEMAuM
         TlkRKEm8/HySSDNpie4bFjR8P0WyNK8Ir2Jfr0I1qhX9L4h4uUEnBpKSGOMUCrEhpbeG
         z5v2OiPFENwHHmIcvJ95WlzStiG8BeR0ZccLe0RXRJRkniuTauX4y9wECt1mamJVUEOz
         Le3liFjQF1pp+VyfOd6EI2NXzaOI4up0CNkuxU1od1hlayJEOkzZlwgpu4CaL8ms5Sgq
         gJKw==
X-Forwarded-Encrypted: i=1; AL+hErEHqtwKe553I7TT9UXGWqlOS2eVtkuuB4J2q/hvh8Q9+KwXrUQ67nMcMseYuM1p8mJVzthXHKdOz5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHd4V1fPy9vfMuzUNBI+/kFUmeuvCEg8IAM3hohiFt1jKkCwT7
	+ntM1y4/jfpVfAY4YU4/zZAVpbIdVgoTndj8z7gXyW0VYCznz0EvLNRn55KLFm+6HGs=
X-Gm-Gg: AZFdTZemPi87V9rbztUYVvnVRU5qhXlEwxjAxeSITpwG+qEUExZlKYZ46M/7wPsixw4
	ROc8QZL9ryjuHKlGtGGbHwC5lsBRoiao7ceAtfE2agBJRflPI7KXqyWrDE8qpDd8m01XYk8bbqu
	GsQDGg1P4+dwGyPKfIOrql8c84SdYP5BhDZoy6DvUs57M8QSIz28Yx4pZaehZPj9Tn1FhLBzLZr
	VH/U9ROh+lNKXOAXCns6AC3YdRzjD8lisFF8YvST6xYWjcLTm2XaTMPagrfgUEhvayWotqQj0AL
	dKMH8sEI+USium4Nb0Cn2A7tAI+VKZzcmh5S78Fvyvff7VP1OtFHZBBW1azSYtAXW5UGcbSIkc9
	MtDtVuyIGJ2m/P2zH7oMpE955B3ljUgYU3O90wxetRX35XqXQGWga0FatKg8AKgYszMfaSRjSxJ
	rxd9/XectsgGj2fy3JA3NFSSWauB8kJfZOXYlFiAqRuG0sf8XyaKoJOrfHlOpC4bssTPtGeyooB
	TwITxZfSTt+bjPP3C35IRi0KqRHgAVzR9iF9mPALSIrqVJdUh0VeK/F0/YlwGn5S1VeoYszGQMl
	1aaAj5Hx44sd8yXaeymEM3J8JgxZP4E3dmN5CmzO+ZpCkv/KCBI=
X-Received: by 2002:a05:6000:455a:b0:4ac:5eed:1d62 with SMTP id ffacd0b85a97d-4e047feccc8mr6689448f8f.10.1796893129227;
        Thu, 10 Dec 2026 00:58:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm2557537f8f.13.2026.12.10.00.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:58:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v4 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Thu, 10 Dec 2026 09:58:44 +0100
Message-Id: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAMRpGmsC/33OQW7CMBAF0Ksgr3E1Hhtjuuo9EAtnmIAhxMgOF
 hXK3evQBVQVLL/05/25icwpcBafs5tIXEIOsa/BzGeC9r7fsQzbmgUCWqWUlkM8B5L55OwCJHc
 oqTtmSZZ8a1AvyS9FvT0nbsP17q43vzlfmgPTMGFTYx/yENP3fbioqfdmoygJcqGcbq33zaqlr
 y70PsWPmHZi8gs+CWhefFmwMg6cNQYYCVb/GP1gENwrRlcGTIOg2Xveuj/MOI4/CC7Y6lYBAAA
 =
X-Change-ID: 20261113-topic-sm8650-el2-clks-c6caf4237ca7
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3949;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=eetnqgWvPZ1X3XIe3wuPOvq6qzLvPs3/WduxR8r/25A=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGmnHKY1I8yGvZOHbkAyvPzMqrXs+SE6LN8eamEO0
 JFngsvqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxppxwAKCRB33NvayMhJ0Z4GD/
 9V06PZzmZLOVd0DLUq4p1w1fxOMGxMsuwQEWSCYtg1U+KZGNEmOmxFy6hJm9oGoCMiWXBFvBVyxWSe
 0e5Z4OmKBZwS7ouvaT1KZHW0Ahx3vJexxVhNBk8Vp64EoWwtbAonOKKKXWw6pIuSuPpdqrqYZC5wsj
 dvpRAMTyxaj8f02BEBbeFBJtqNgwHmcqEZNc9t+CJxClC5Tz1WyRuNVmjsZZFYMsL5NjQZc9ABT0o2
 U9O9fy4Bm6Q5i3eaWhnsWq/msSbtLCPH4HB+cN67YnBfxKza9OJl99VShszU4ZrQOTXy/CcWBZLYwo
 fG8oHYCqwzFXxP/wuzsy5ujxo64TO6SjBaM4pyGO06Hc3ojcU+5n/cDF7IDWCHXi/62qFtEmTYbNC3
 ZAF81V1BPA+fz7Ch5aWbyliqP4G40R0YpNkNcBXByzt+9qJ/bJRGvW+MkfmDISI0mILv1oUJkPa9Bu
 XnWAFaAttdJWgi8C9JVb7rH45g9+ZrjG6Dv/cyunJsJtBovtHWx4MqQPk0Ta24CSTALWcqbN69FSQw
 1xcL82qwa1uboUMCU+2dhN2kBaBAtpt2YV4ul8PUiFvXuxj4ks4BuC784KUgyZTmUM9/k7sXnF0twI
 CNSDh/HDJIE4EwHOCIGV13j3MCcgCMO6E9ta/QQHmuMn74oKbJ9FUZJq71gg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the LPASS clocks (MI2S bit clocks,
codec macro MCLKs, LPM memory clocks) must be controlled by Linux.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v4:
- Bindings:
 - drop the clocks descriptions and add minItems/maxItems in the if blocks
 - add the audio CC "tx_mclk" input
 - add power-domains on the AON CC
 - disallow #power-domain-cells for the core & audio CC
 - renumber clock ids from 0 without holes
- Parent the TX MCLK branches to the AON TX CDIV through the "tx_mclk" DT clock input
- Parent the codec mem branches to the "iface" DT clock input instead of referencing the AON CC hw
- Fix the DIG PLL odd post-divider encoding (div - 1)
- set up pm_clk before runtime PM, propagate iface clock errors
- Add a TOFIX comment about the prepare_lock vs pm_clk deadlock
- Now AON CC has a power domain, so enabling the GDSC power the power domain, iface clock is not needed for the GDSC to power up
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org

Changes in v3:
- Moved the clk-names and top and only added minItems/maxItems in the if blocks
- Fixed clk driver commit message
- Fixed lpass_aon_cc_main_rcg_clk_src table
- Fixed lpass_audio_cc_tx_mclk_wsa_clk/lpass_audio_cc_tx_mclk_rx_clk/lpass_audio_cc_tx_mclk_wsa2_clk parent
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-clks-v2-0-8086440e2c09@linaro.org

Changes in v2:
- Fix qcom,sm8650-lpasscorecc.yaml example
- Correct lpass_aon_cc_ext_if1_clk_src parent map
- Add freq_tbl to lpass_aon_cc_main_rcg_clk_src
- Drop comments
- Drop useless lpass_aon_cc_tx_mclk_clk forward declaration
- Add common probe for  lpass_audio & lpass_aon
- Use correct PM macro
- Use pm_ptr()
- Unregister aon_cc if audio_cc fails to register
- Fix corecc pll user_ctl_val and ops
- Fix parent data index
- Drop pm for lpasscorecc-sm8650
- Unregister lpass_hm if lpass_core fails to register
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers
      clk: qcom: add SM8650 LPASS core & audio clock controllers

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 175 +++++
 drivers/clk/qcom/Kconfig                           |  12 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 769 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 506 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1540 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>


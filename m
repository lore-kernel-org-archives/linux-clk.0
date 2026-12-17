Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501763;
	b=xh9tLp//xm3QhACySWSJhZuTErIaICtkJIRK2tVruMuTnvtgZMyTt/5VUTSOJpZdT7ev
	 x+0y0Ms/F7QjYUSxRjxEWautaC4NUi0A6FmsVFOprSzJtSEWbkySozGRKif5jHAMYxQbC
	 UtA84bS2i51cD/FGDS4XgkZVc3z3f0qlZzDoR9J4W2WkPD+hjcg7xvYgwbuckcJA93vlH
	 H0NNit0RJ0/Ozuntmqm0N+VHLdSrTja4j48drDtB3I2MvE95EkU73IovoQDjr8rsGR3Ak
	 bM3RKhp2hobQVzRrMH6+bKf2y8RvLY3nUUgpUF5wXffugTYefrv94bwj21mA/oof5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
	b=r/SPhg1/OXRcXDc/KXrCvvbTcRMLiE272EXtWpPlPuO9FGxGBxDKvz7F0k7wC/aY3hpd
	 wNUFlSY32VEHqBlRKsH5aoVB4Fgp8TA5iMqhJ6I+ECVs5Vw04oDuHKH19dBn87SFq7LiG
	 ZcehZxO35BVt9yjvS7lj/UsIE/aiDE0Giziqno9T0d2wBo90PGE4A6V+GK8vtD41dgkUN
	 kEVlliRcY7w4zV090fltZXSyH+ja86RMpUIpHf1F8Rvp7qZTRQ3V8s++UYscvDLRZYcMp
	 k7VXzOpll2TSAvd4wWpyHRje6+Andq+BWU20+kVGqxmlA5HGHH77pGjnyzZxzR0vAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uokn61mJ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E29606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 10:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uokn61mJ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5678b92ac1so86929566b.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501761; x=1798106561; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
        b=uokn61mJZhA0fmDcpa0RGcIROJsEmQ5QM3TJPVf8K44O6TMxTW023Umg3AzvXBq6PO
         E6LqdOh8aa8Ulgk/PyjAkCxRV28yVsjg0rEL1oI2VTidOsUX51nzH+FckP48u9LS2ywD
         yyyUKQryKhg2SwBKtrPf5otO2iesg2vvlXHqD6y7141EEO9kjymhofdCpVo1IHE1KKkV
         4RSqQSVTQuZdLvgWANEsDgR4tmMpghUCG+pSkR/eWLbZEDxxAlifFzbDileo8MPA4yIn
         143m6CMDcLy62IQnQlJLHPQBgcKvSieyKo2CW2KhTgsFm0mIYvawrOYRi7PWsrpBj+GT
         Fzhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501761; x=1798106561;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
        b=wo6XAPxDFkAiWTJpigURpV0OXpePEdAwb3Ht8110x58/AWf3/1eBRVijNym840x0NV
         tRuOPU9sFqH4ZTH/9/lErp5YLOJdrUARcfpMihx8Mb8wt5mdPNPpimdumM3dHPtbf4Gn
         IcY4Nr/nAxtEaPhgoovf1JYFV8tx+Kl3/c18l1cxIYdj+suBUTrOF3wF+WVGiaE9PbJA
         rRAvSJHIG/M13HH0PyqqWEesGeeZOrH0r9L3UwyxRsS+eOfbw/LUaX12lp3MVNBEkkiX
         YxqJ8S+26xeWEi18s1sV3si9tK+SKSUSvf1NzjueX6EeuoY++PdvI6ahd/ZZDF57hw4w
         7rWg==
X-Forwarded-Encrypted: i=1; AL+hErFwsdF8CJJjLJHwJNpXSqMJOpJZJNOJdx56GSTBWP5vkwcb7/6wnP+FksLw4UmX4Klk8oSk2nGV9WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgmqFbeA4XVp7b1ZPbzY3RPysrZ1QQPwy4IH31fpVoXPlA0E/R
	AjxpAbns8RhS2yFfzGpahY4Lhcaoald8wpql+DNfwYBoOqZGnKCapyM0+e11wRb/ie8=
X-Gm-Gg: AZFdTZd0L6DFhi9dSv+ixZdwp8J63RXKPP34oaOBN16FYRWz+vu4WrJPtFdcAnwZUb/
	ii34s5xevfHy8exlZTHn9ASjE9lT2gknCflZQh6lXxkyHDhfs9W+knJhkzDzeDyurgd3mKc+KVg
	q8OaoUpDwEv4zcJBDh186Tl0up8Brn6/mEZMptPx+tkgbAetxVkBx8RWzDLYjNAtL1sE4i2dpD3
	NMCZjrgykAgyFf9BksEDFl0jSLS51pWDgWdcloNUEkzaTEuNa4vOTemPpm2InWTfbKO1rceca6c
	YO3+CWlkxlPKk2t8utp58WTgNOH7AYoQ1twHLnt8GTezSNzJwg61hbgkrMTadLML1drYB9M6fsO
	BpLcTajcThgH/I0HTuFdqJR+P8WNC3LPLzNqkUude0hwEWT9LVH7hCsAudzJyFyuF5KtleSbPcf
	n7iN+C01uj0TSYopchFzw3UHrdphYqJCeK9biOUZRSXMu5V23Tg4U0oeDY/CFx9fqhAPtAvgrUh
	Ye7G/2CEImblTJsLAg1SacjExjKcVYe/tqM/nUV/fnauL9EAtX4FO8Alfp456sTanBWdxMz/Y6i
	n1WF+zytW5RCQgOWf/e+IpLvWLN4kz7nDS5e7wmj9haMLnaxcqNoXa8vNIYAqjmdezBhtVs=
X-Received: by 2002:a17:907:94c3:b0:c56:8cd6:46a9 with SMTP id a640c23a62f3a-c56a37889a4mr81938766b.36.1797501761216;
        Thu, 17 Dec 2026 02:02:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12174645f8f.51.2026.12.17.02.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:02:40 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v6 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Thu, 17 Dec 2026 11:02:35 +0100
Message-Id: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADuzI2sC/33PwU7EIBAG4FfZcBYzDBRYT76H8UDpsIt2ywZqo
 9n03aXrwZqmHv9k5vtnbqxQjlTY0+HGMk2xxDTUoB8OzJ/dcCIeu5oZAmohhORjukbPy8XqBjj
 1yH3/XrjX3gWF0nhnWN29Zgrx8+6+vP7k8tG+kR8XbJk4xzKm/HUvnsQy90/HJDjwRlgZtHPtM
 fjnPg4up8eUT2zxJ1wJqHaunLAyFqxWCgg9HDeM/GUQ7B4jKwOqRZDkHHV2w6gVI2CPUZXRQRt
 HnhwYs2GaNbP7VLNcgwFDR0ao9i8zz/M34JscXeQBAAA=
X-Change-ID: 20261113-topic-sm8650-el2-clks-c6caf4237ca7
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=lbR4D5V6rEz8mjfjBfM4NynSELNEV3reTOA2aW7sL18=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI7M/ULcf/Rr7Zm9IUY4qInDABFyebWPsVydrALRY
 zuXXuzaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOzPwAKCRB33NvayMhJ0cAOEA
 CZYyJKvNATd8AW3zsyZyRQ3cW3NKyBI6B/3pgbuEt2IG+nfrSI8cOSi86E9zDROWqPxt+SoRAI3C/o
 kQSk4hPMGPSEHwgDV/1Et7xeJar8zytq7RLWfsoqoQTFGW9t9dwJInNY+WdreX5T4wWO588ZEW9wPo
 imexvoRqk3EVx15cPyo0J8daRKUvssa7EI7qXXm4a09S63kF3zldcM7jN1kR7hoJDM3IFjSeJWLqx8
 Xjcl3NUNd+g9oevX3Pv6MeumSwL429xv8xnKuhhZ7V9IOdSL5YibV7jJcJuqUO1Ms2AoEw6aELHDJu
 Iou88/di3NktCZGFTqzMhR0qKb/q9P+XZtgoev9B1aESC1OsNnqgsgLTkUbeOvvZ4dfSw0hI6LsHuT
 ZlSZ/R9YHdGBz/wSKv+lq8otFYAJfyNUCd8tu8pHP6JykEaKIPCigj1fPY9hpltizxxFg1fOYtyzRt
 BYYhOXtUPFr/IkSn2I2TNoLYuSufQdORvrWeqrn7so55lOmYPdUDEhl5HJPWzWvrUwWMX5GwQGFvP9
 zqQHMlM+p22y4YYG3nado1rGYuDxpzUkCOTFQppeUy0WnWswM60AqirM8ck/8XQXbHLcsGMNNEjeyu
 Of5Mx7A47/wCXl6OTs75IIyoj82gdp/N7V7EASRu6GM++GBt3xbJu51sCP7A==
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
Changes in v6:
- #clock-cells is no longer required for every controller
- While I was at it, fixed the lpasshw register range in bindings & driver
- Collected driver review tag
- Link to v5: https://patch.msgid.link/20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org

Changes in v5:
- Bindings: move power-domains to the top-level required list
- Update the copyright, drop unneeded includes
- Rename the shared pm ops to lpass_cc_sm8650_pm_ops
- Use platform_register_drivers() and module_init()
- Depend on PM for pm_clk
- Link to v4: https://patch.msgid.link/20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org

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

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++
 drivers/clk/qcom/Kconfig                           |  13 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 762 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 504 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1531 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>


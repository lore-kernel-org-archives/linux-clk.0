Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588178;
	b=Kb1Gs5Zo6aUbp0okp+StyT2+tXJKbHwt93RWkSjBm7KzU8PmrhSyeNFPQYYuzQzS/gl0
	 lPLgczsu6HmENpvkm355rlcfRDPqunKgd1WGGAoQGs441yrM4CwmA+CTPmq+bkFNM1er6
	 Pt06lZo5n++Cv1IvY3ULVzIQC9Si5ooThrlNlzH3WGWf54s+gT0AHyAXuJjI6CRgD7+Fs
	 EJ7Kkvm++ddwCgme67Qtc6JdTLUL8Xbx5bs/GGWUKLdTbt58gWA6meT0Fl+oWvyThwaJw
	 4mzvwlALuTtX7t4C6CUUny4KYWvEBWKyYEw6QvOG2Mik026G3meV32/loRGOalGhXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
	b=CbAtWk5ZCKOE58pN72EMFXTdvUyAz9SE8fwy++jl8GhwujzXunH0SEMeWAyl9t3StCVN
	 yISoGi0MeFWCAN/SgVtxCoLcHC0RpcBKhwRLDtqGgdW9+VDFw0P/LlXrdOx6ZeQfOtfPW
	 Tl2hv2pdLM9t07FXrq34JnkBJbq+OpnjHi+bvbsCQYW+Hgsga0V/Szoa+VJI6CuLGOxt/
	 OpZ0askhTDGaS8MsdFV6zfl1I3q6zwNBK1U1xzGm5pL0/cNRetNvoeEhY+En3GCYsLKqm
	 Hd6jeZq8elYglftvu3zQhhkkeSBfMIGrrTyO3pSzct/yxgbyho1jd0C6mb/LgLHUbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NlICM5V9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D64606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NlICM5V9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso1296135f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588175; x=1798192975; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
        b=NlICM5V9cqEvJQxOLWm75IfTUD6qrgR2XLGoJjjv5wD6k4h+xf4D0HLCstqgM/FGpP
         D5yRKnxJ6HX73zcbk6wfX+GcDmkaZur1KjBTpf+eUCKtkymQoVm/qXF9Bv9sly4dlMIW
         uUlibBJxXlXexWTz8MaOvi0+cxkEUTGhoJeC4WUsZpMlED8xHNbwK+RTsMf+zi0HHnjr
         EiEZeB0tqDATgM1nlaHSzdfzAKc15cMfqrxetbnes/obNYhMC7lVhScB2Occ3cAD/mmT
         tk6O1uyGCbfwPTfTx8r/3qKqOj1Kc0csDVGfnVt/CbTx6Vh9HY5NMObdOrVgP4QF7U8f
         zLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588175; x=1798192975;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
        b=AFL7NWi1Mf5/5gEqv5qjm9NJ8j0UqZkLATAxE6UgvTV+sUyTDXhO12vXiIkG69wq57
         s+6ABRph68QCMh0G8BYGmmak94vFeEtlf1w4H0SG5B2mBZRWMxpOph2+EDYYxNOtRERM
         OUY2gfxevBO2V7OBQQyIwuhw8xUdwx50miN4yClYl35erAvqhnQqGYmDrMXhiUgynwnB
         16BT0QuHogJI10ZL/zCunOR/Tx4IS82sJrgFQdMg02p2rlbJ4czizbkFZG6x4sfrPoPA
         Pq6kvNTCh3QWR9UT8W0JfDwHrqZR1sUfxV+Eqe1b3XErTXYSfsG3MeO76Yes7/iZZSfD
         VEIA==
X-Forwarded-Encrypted: i=1; AL+hErFwc4LsLFFhpa/EwEp4G0/3IFz5/OC5Pmlu02/VIXMsqT49C973fSkpQKIC2pQLhs1iwVO46+8d9b4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIH7CJSyPzta8YV+/W8QtUc1XDvwyoarPYUpFquggAydHzgxvI
	M++qgzuWbPqqtueBkXN0c7FtVX7Le9KuhY5go1ZIx3OJ7xn9qjZZ0R7JNRjF27m1JqQ=
X-Gm-Gg: AZFdTZcjWK5gqblv5x2hVg14IiMo4AYLhoV2hVceZB0KwXjggMaLXXdSGIbBIsn3q7L
	CrQ74orZiLfiNKsP9AFR6Zig41y04M978r48vvy0ICANwR7b7MMZt3ryZp4tYwz5sVUBLXGyo0K
	efMuMYqm161j5geRMf5Thkt7xyrD7BuuV6J7QK1XXX7hiQV72WY7ck4nonXU4gh9AjtB66fc0nQ
	WAjFIzbwdCQZ1AnGhXhyfDtwPiiwrFTwlQ6hCMMYTfmWjsruJsOVZRLUYFUgKn+ADtRB/myqMji
	NY0U6p7XZ8IX4TgZO6vm9iRgo/n8Jb77C0Nk90HyY4fo0rkpzd0BOQXR0JhSdesB6lSxw5SZ9KV
	eYDB/GnWLJJcGpi6i76W0qDh7gOKWT+w5e5+5bJdgwWEeV/6adF20xjlk5Zk6FJ2h9RqbS/FXe6
	nf5BqlJQrVLmzBvXynSGUAwAJ+lXPE3C8cZgu46nld+tRXPW6PowK/YxHR25g0gW9hHpBCE2Gd9
	J9t5YyN8YNdjjkI5TUHzuPl9TwNRHbniolooif1CJx8/jH8zWzeF1HvWxJcwLC2HKMUAbwGbfqK
	dqJI0/99cdK5LjJxmLTkmGtlCBb4B6AdDEpFwUSNlmo6WhS0S/1PZpH9YlJCLldIkOGTH2Cx
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr88963305e9.9.1797588175088;
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm322785765e9.10.2026.12.18.02.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:02:54 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v7 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Fri, 18 Dec 2026 11:02:50 +0100
Message-Id: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAMoEJWsC/33PwU7EIBAG4FfZcBYzDBRYT76H8UDpsIt22w3UR
 rPpu0vXgzUNHv9k5vtnbixTipTZ0+HGEs0xx3EowTwcmD+74UQ8diUzBNRCCMmn8Ro9zxerG+D
 UI/f9e+ZeexcUSuOdYWX3mijEz7v78vqT80f7Rn5asXXiHPM0pq978SzWuX86ZsGBN8LKoJ1rj
 8E/93FwaXwc04mt/owbAVXlyhkLY8FqpYDQw3HHyF8GwdYYWRhQLYIk56izO0ZtGAE1RhVGB20
 ceXJgzI5ptkz1qWa9BgOGjoxQ7Z7RW8bUGF0YAWCkkT6AFH+YZVm+AZA/uvgrAgAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4750;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=pR9Q9KWCTnS8xa76vW0Dra67ETjUkPRqFL1W4OWzmeg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQTMNT9JxITRhyvCOBT13DDotKTZTFb0GHPZsk/e
 KRkKoA+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUEzAAKCRB33NvayMhJ0XhUD/
 9f8AfAi/a6GVs2Zb6GkipGNZq0luEwGbs7yg0OV1m8gAZmLeGdlS5xk7YV6F7SXU8zJCveSyPT0SJo
 TPJxYHEibTJPBx/7on1eUB9psMzVgenARon2sbmglyEDdppLefw0dNjM4UNenr1t2lmlhIPuQ7OuHC
 gZTde6ZXtSfL3fKcGgOK/cKHLRdxC+w2Jqm6bkefE0YNK2ixXlSrGlAfAj6JfS+Zp1hYaVPCq2Wmoc
 RVNNZkEjy+pA3tY23EV0a2JfAkjazLSyPQF5c9qUau19MqLNNxQzVe80AqDJsYn2BqcotBC9kYTmmc
 0IenZ75lMW0UPnZxd7qsTOW+r+zk5KfRC+MWKkJzu25sPXDuoUixcuwYVYR1H7JWwAHWY4qnKdqHGb
 mzjLAcP3LHU13kmUt+uHa2sDUkmW6sSKBqwaRoQ/PsxFcqkNikYMqGdfjWyPSE9wundYelV3WjnE3d
 A6lFRWopQZhjhUjk3BFujqPw8n97TYz2wm5hoGaFj9KjP0iQqM4cidh72TNMgzwM8INrn4/02yuQOs
 IlMclM+acP3sBVu06gmsNdC8e9AKW7+A0FnBVoBqpf7szT8j5kSQYQVPMKeJ1L9JAddy8o8AkvTIaT
 odIvj+WM/KhiNXURx+okhRO9VkDRy+sk5x9ZQhi7Chj5ToMF5jcidX1/DJIw==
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
Changes in v7:
- Fixed bindings headers copyright
- Link to v6: https://patch.msgid.link/20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org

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
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  45 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  28 +
 7 files changed, 1527 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>


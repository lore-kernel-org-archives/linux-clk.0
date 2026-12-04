Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413368;
	b=zWq/o79+H4DrjDP6dqUNn/00WodNl4izNEQB/Weh1r6s2rr2hxj+c8/znn5lQIBI20/0
	 u53Ok0v947KJnypqx9NSsrG52LyXpOpIxC9mUxJsTGpdM5GEA3Uq/p9Yd25u3mLm6kyiT
	 l8M33RsVRFL/5sCUM42UWdrRxP7WXf29lnXgRaWAmSNmGvESM9KElsssF8JxWfgoPgYIg
	 PjX196yl1kbvqNnXTMTZQ9VXrEcTc8PGpIEsUE709eBAIhDYTtduhseUcAaI2y3lzEt8M
	 FdE4whmRRMPWLc65vlySzB1oBCdeHnmwiF3xxiMGHulcZWjwvLJEkajvYBLCaU6TMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+CMrWIVfGLwTwChazwdKmhpOho/1bZTA2fd442aCEpY=;
	b=i4dr/JW/LafAzQOI/yv0UcsYacS2dh1L7SambgERNNmdFqsYI1vbG2bwxHb9isHDct/e
	 g30XuaJv+XP6iN9Jssiy29VkNTm4ACoPG9pyS1c+0c6jsYooSiaNuE5/0s+0MRfYPkhGn
	 kjOzTja3JSLz6SKfmhEZhtespg2Q6me5BSM+nIrI818nCfRC5bXu9PhonhCd4SdlUJGB8
	 zijbt1L2AD3SSslAXoJSxHzyjb8OR+ZMspYLSbBTy041XPJSA/EZjkKLd1iW9vvpy+jPM
	 6TEpPnOy9UKUzJy53OkrnPlMRD8QxTc1f/wUMFvdjPTpKEArPnRBeryZzs+rS5FwhUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0YE67tA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF5B606A33A;
	Fri,  4 Dec 2026 19:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0YE67tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966801F01558;
	Fri,  4 Dec 2026 19:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413367;
	bh=+CMrWIVfGLwTwChazwdKmhpOho/1bZTA2fd442aCEpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k0YE67tAdTKcrFYO38fXhjdhpDza3qBfBSbSa723UsdWOq+m7kTAWjwySc+WnQD8o
	 EyyPtIJLRyhbUf8NBDq/TAxC5M10mTIxp8hsCM1yZU/0+HqG65slR7ORXkQIkJbSky
	 lZ9P0fKqSRtRTsxoJ2VrviNH1/n1v/HFjWSP+YqqPvuJYw9u2lZpTNqILayFV1TN/Q
	 hAYUIRlbniXt2gLC3feTmaJb/dG+1uVWlaUVLT1GEemP5O5eLOZ2Ubl22COkP7cv2o
	 Z4ppnkKSClNVlePD+06fR9W67KsjRt0fZtz7uDhF7+tgc1k74MGjo8OdPxTY3qX5HM
	 yKpJexvhBH1mQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] qcom: videocc: Fix sleep clock on Glymur/SM8750/Nord
Date: Fri,  4 Dec 2026 13:42:21 -0600
Message-ID: <179641334359.1124094.7783775410301881806.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261017045817.1506961-1-shengchao.guo@oss.qualcomm.com>
References: <20261017045817.1506961-1-shengchao.guo@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Sat, 17 Oct 2026 12:58:13 +0800, Shawn Guo wrote:
> The video clock controller on Glymur, SM8750 and Nord has three clock
> inputs: the board XO, the active-only board XO that feeds its PLL
> reference, and the 32 kHz chip sleep clock that sources its sleep clock
> generator. It has no AHB clock input; the AHB clock the controller uses
> for itself is generated inside the block from the XO input.
> 
> qcom,sm8450-videocc.yaml describes two inputs for every compatible it
> covers, a board XO and a video AHB clock from GCC. For these three SoCs
> that leaves the sleep clock input undescribable, and describes as the
> second input a clock that is not routed into the controller.
> 
> [...]

Applied, thanks!

[1/4] dt-bindings: clock: qcom,sm8450-videocc: Fix clock inputs for Glymur
      commit: 998c7d18798264a9efc155dc3b7a30ba904236c4
[2/4] arm64: dts: qcom: glymur: Add videocc sleep clock
      commit: 49451b0c1bb65e5ed6b77e3e5908f7e69e44eae6
[3/4] arm64: dts: qcom: sm8750: Fix videocc clock inputs
      commit: 724dd85766456ab44039acbb5afd7dd170001ea9
[4/4] arm64: dts: qcom: nord: Fix videocc clock inputs
      commit: 59a04ef66f4e975e2101f23af56ea31f20db17b5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

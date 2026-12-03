Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269752;
	b=V/23d3PDsMVG478LBr1rMLVdO0TEYRNJOWDvBXBcKfCs9cej9jvZVrVKCnVnYVg7BuJK
	 aXPD6sLZBFDY1s4apg+NMBSQ1RQjcoDgEqwSbORIQyBUoFpfo1AlNhNgJH2oBRTew5mzk
	 +h7ibEok1OKX4N1stTt+32jYmbl+6QLwP2azBlMHHB9g2ZUT/yAUs+Eu+hOSL1w1bnHox
	 gK06/0qETBo/2ulnl7AA1IrT0wFICOlGFZ8k4HrTxkBbopIzZrr2nwWxus/AjkQssThHi
	 hbHCUJhFtsfykHL+4TeGthoL0hTGqCdV42RLyxLidDGp+LVBN2LAJSXKVdejGtMqXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g/zsYqxibywoa6JESGRyVyFRhmKRJ8CW2VZzmAfuMlY=;
	b=1hJG1dVW12e59L4UrWRdnMYt0epQLBG3gZsPHTwD71CdeWVo+3XA6pEsgOoGU7xkBAFZ
	 aVOQrqH5vFNYgHWWmhQIh+D8M6tMgZumG0mQTYy0eTCG0F9XzUZuESBcafCftrieDKnoR
	 c71T57izeMcBdpXSg4dk5tGQtE9fA6IWZmvoc7yHQ6jVeaqPk5XIZwQ1bPjFW9LkXXsmz
	 CoL+2KQ8BFbcPB5KvfueFfW9D4UwoKm1oN0mJ32ULjeSqAycvAc0MeHLJ9obOcpBsaQH3
	 CWX/qOIS7W2hUeBvrZFa458QGQUilysSBPyFVLqjUMMhpqEI/O9cDoUhIRg4RQkFV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUfcscFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D903C606A6A2;
	Thu,  3 Dec 2026 03:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUfcscFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C58D1F0092F;
	Thu,  3 Dec 2026 03:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269752;
	bh=g/zsYqxibywoa6JESGRyVyFRhmKRJ8CW2VZzmAfuMlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PUfcscFqIKVTV1ZelPYAxJyzq+uI+lm72t8J0awvYHezRZ0aPJmsSyTejqipeIPCo
	 F2HbQsxT70+mKTZy2KldD5UDZFWLs/Uffv/Hs5Bc05qAkeHSmm1NBSjrXhVPYiDvUl
	 0sg5sTFyf8BDS/No166PcjnnkGrgHUIMVzE/N2mzEaukwY8DUhaZR9zUBlvRKmpnz1
	 SIwbXeovhRQVYKcTW2qlLnFrSj6L3CZjsOs6qP8hHQH6aPbnyIsbmi8O83orayuOww
	 Q76IWrSXstP9p36EDU+jeeWJiTrPR33OAbnYz5rkzzgZ/lElppNK0Apnu0qKUF/dwK
	 7/KtCUaHbQmQg==
From: Bjorn Andersson <andersson@kernel.org>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: abel.vesa@oss.qualcomm.com,
	abelvesa@kernel.org,
	taniya.das@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/4] clk: qcom: Add LPASS clock controllers for Glymur
Date: Wed,  2 Dec 2026 21:48:41 -0600
Message-ID: <179626972540.564856.9724686092948959567.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125131757.1163466-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261125131757.1163466-1-srinivas.kandagatla@oss.qualcomm.com>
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


On Wed, 25 Nov 2026 13:17:53 +0000, Srinivas Kandagatla wrote:
> This series adds the two LPASS clock controllers found on Glymur:
> LPASS AUDIOCC (SoundWire RX and WSA1..4 resets) and LPASSCC (the TX
> SoundWire reset). Q6DSP owns most LPASS clocks via Q6PRM, so only
> resets are exposed here -- enough for the LPASS audio macros and the
> SoundWire compute-mode controller to leave reset.
> 
> The programming model is a near-exact match for the existing SC8280XP
> controllers, so patches 1 and 2 extend qcom,sc8280xp-lpasscc.yaml with
> the two Glymur compatibles instead of creating a new YAML file (per
> Krzysztof's v1 review).
> 
> [...]

Applied, thanks!

[1/4] dt-bindings: clock: qcom: Add LPASS AUDIOCC reset controller for Glymur
      commit: aa7e12b70e4fa7f9341ca7845ad2367991cbe9aa
[2/4] dt-bindings: clock: qcom: Add LPASSCC reset controller for Glymur
      commit: 2b00cbd28ef7ac6f8f42828a24269e1fc3a28dda
[3/4] clk: qcom: Add lpass audio clock controller driver for Glymur
      commit: 7d20ac157dafab436e7d0a4ee4e3cfcfdcd4cb18
[4/4] clk: qcom: Add lpass clock controller driver for Glymur
      commit: a26a282a432eafd0c37420f176b1ea293708d8e3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

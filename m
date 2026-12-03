Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267053;
	b=pPG/p1u9u2IkZwhWLY1BfXIasSqycSDMc3L99MUTa7WZh/0PYhERxEFzJz62/c/Vg7a7
	 jOMXZ9NZaD+iEMPsuDMUcKm27Q+1cENhIVSNZOCJ5hknFm1slVsrELxH9eaW45aURjIUs
	 FKoa+b8wMGrfqptCcLY32ILsCWh7kwV6FKv7CTD8Z1JK5EjQA14kkN9X8FmxPTa9YYinI
	 +RL3jH+CzG2eZgUxQdmL7m/TRZKKvTOBGSDbe9DcY3XzhKgHdkkw5QbNAD+WnMs0l8Fz8
	 A8Pp6MrRDbvrbPXi6r2O4FexGEN3scU62JaTWFj1qDBiahNyIzPTPf8wzSH3MctVKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jTziYHldd8baaQRTRjAcBsCXy56XOxBS9P97lEJdy1I=;
	b=fXfyKv29N7nWQN0Uerlt8g4LxYUNuxEgLSMUJMnar3SFvYFRpy94Tu/YFyASFkB56rPm
	 ltLFg7AxTn3hjjtKO4fXBl93thLO2y2xJVTzbtrjAZHt3vBTKKIiX8bxx+eg/EhgIT4Ec
	 ++2njIQam1fFYgzIW+u9qV3GlU53Pf14AHaZl9HfCP3WMHnQYicZGDb8ZojPj4zU8t7Qb
	 /JOQu18XKIhJP+L+tg2BbVQ2R2k9Fp+WEOvmlS3wGVfQiFc8p/9B8ZX8I2OqgWw/xHsjk
	 Z6ljapeV5KcoIlpNnNVarbRQiCFQ6yvHaXSGyowvrDl+qd+MJFGr8ghGmO2n7VJd02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lNV3yMX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D65606A69B;
	Thu,  3 Dec 2026 03:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNV3yMX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6131F008A0;
	Thu,  3 Dec 2026 03:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267053;
	bh=jTziYHldd8baaQRTRjAcBsCXy56XOxBS9P97lEJdy1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lNV3yMX/tD0iomBzpjHRSBYVJVPe36QsmM5M3I02mc5XBRP0qUNY5KMi8B3X54eIc
	 kXDeSf8D0g2kFLjjv2C5rau1fw1h6jc5T6oBf272GEwN7jkXDR+0NBN//2egQVk/eO
	 vNkHpMewzB7Ly2/XozH/Iv/eRgR+UKZ8tf14rPCgFuesXzR2UaJKzQWN4MUtt1kTPh
	 TwsyHUzme4vxSg2YdWdBT5Y2LF4biFfIu/JEh95iwN6rW1G1jMq1yhh6iWeRZYXmm9
	 i6JkbxeRVKozf+IMdJDd6g0+ohNQilVAQV4XPhLIzNshDT4T/q1Cd6BCO2OECumJ89
	 oiniLRkbZnBHg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: usb4-upstream@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 0/4] Glymur USB4 clock fixups
Date: Wed,  2 Dec 2026 21:03:41 -0600
Message-ID: <179626703007.392760.13317260499428687568.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-topic-usb4_clks-v1-0-531ab5635c03@oss.qualcomm.com>
References: <20261123-topic-usb4_clks-v1-0-531ab5635c03@oss.qualcomm.com>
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


On Mon, 23 Nov 2026 19:34:30 +0100, Konrad Dybcio wrote:
> In preparation for supporting USB4, some clock driver fixups are
> necessary. This is an echo of a previous series regarding Hamoa.
> 
> No dependencies.

Applied, thanks!

[1/4] dt-bindings: clock: qcom,glymur-gcc: Add missing USB4 resets
      commit: eb680bef0743955a2880ba98424fe83ea9d75acb
[2/4] clk: qcom: gcc-glymur: Add missing USB4 resets
      commit: dbfe1787412e25dda4c5b6390ce69f4db24a862d
[3/4] clk: qcom: gcc-glymur: Set FORCE_MEM_ON for USB4 uC clocks
      commit: e65ad6245f68875f1b267f8e93cdc02fd59978db
[4/4] clk: qcom: gcc-glymur: Convert USB4 clocks to use phymux ops
      commit: 541c6662d5092932b730c78ca0dea5145e195d57

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

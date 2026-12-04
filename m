Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420429;
	b=fwSzYfmEOLx/ebN5ftVsTl/E0oRzfP2f+1ZLNR0jWPBaVFEmKw6N9UWkcFlzMsTJK0Ts
	 AKG59KJnhfciY2Sa0mm5DH1My/7MQ4MUQqkeveXn9stE8tXYCWpc/PegwjGz4XnMyJlN1
	 FGSPG8v6mXoGr+uhFOkmbtPKeD2SmvJBbtws+0vxPhTlDuY7PUFS17rXAGW5o0kCtNIyv
	 Vwsj9ku/0MK2Lv1u624tND20xiIXZEfwKkqCf70X4uLA5A3pIhjXzflMl4sKjF9n/sc9Z
	 NKC1YyL+ZqTtdc6ffYlcYU8wn7Rs9W6agKOX+B+1Jlbicsi9UF8BZEgqz8NIEWaCHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=K+NOqHxjCJdaY2NMiMLEXpRMN6OoZgDxdDNbIS8UCn0=;
	b=3KLf8Hz422/9jb0vggYYUrLG7cCePBj+R4UIM1BlSytzVcmXkZY1Cb0guuqDczlvqEq2
	 Ds0/y/e3/5qsDjQkuzQ4bA8SRfeYljV1gu5vs4515/sHbro2iqMFb7qekZTWFvZb3/hcW
	 odGzw3iqjX7GjWo2f6jP+5DAIaR2sf9uHMtFyByqaqTJB9l32+aXWMgODT+iWKymHnqwq
	 Z1HJuQkmJBwM2J3/9Re9Y92+LX8SWOfufxlwmGND1ol7X6Pr5MI4VW6fi4yydJymiJMJ/
	 snLp5HKvLooaeK43JYZeT/P/zGyjmhEj6ALtfpi5EbRLDqvCv+YJ0xWVd1WnFnlfDtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLMNkxCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473C260A2621;
	Fri,  4 Dec 2026 21:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLMNkxCC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4851F00A12;
	Fri,  4 Dec 2026 21:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420429;
	bh=K+NOqHxjCJdaY2NMiMLEXpRMN6OoZgDxdDNbIS8UCn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KLMNkxCC9QkrmV+OlS1Vb5zrSXRVl+pWW22WXNQBdcq6Pu4YODfWhGb7AOsaKw+Da
	 Axthf4mQi99E1VPXhiJL215RjX5q5RwlmDfGO21BBp5cZJEWMYa1xOnd8kwgTo4llQ
	 20yMAoh5fA1aAfx6aRhWJKmmzmiVPC35O54jr6ccn4NgffXpDgkHwYy9ySZxZwinr2
	 xZ9en5q7gIHl8B8kH4+eoN3eL8BXOiJzvOlxsbUrPphkeYRT2o9YvGtvp0G08v7lhG
	 wqv8cLfBewZM2a8cvAuL43tC2zV0jmK6gcA1QVvRc4p01ZDrPPpPVmIe0PtA3neitD
	 JxQf9KCCa/hqA==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Imran Shaik <quic_imrashai@quicinc.com>,
	Ishu Brar <patches@brar.si>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH RESEND v3 0/2] clk: qcom: Add SM7250 graphics clock controller
Date: Fri,  4 Dec 2026 15:39:51 -0600
Message-ID: <179642032066.1328189.2094204934931862420.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
References: <20261116-gpucc-sm7250-v3-0-df68449f0e36@brar.si>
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


On Mon, 16 Nov 2026 11:51:31 +0530, Ishu Brar wrote:
> Add the graphics clock controller (GPU_CC) of the Qualcomm SM7250 SoC
> (Snapdragon 765/765G/768G): a binding patch with the header, and the
> driver. It provides the GMU clock with its Lucid PLL, the GPU CX and GX
> power domains and the GPU SMMU vote clock. The driver is written in the
> current style of the qcom gpucc drivers; the PLL settings, frequency table,
> register offsets and GDSC data come from the downstream driver of the
> platform.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: clock: qcom: Add SM7250 graphics clock controller
      commit: 26400296db453528b5c4bebe8582d7452d967936
[2/2] clk: qcom: Add SM7250 graphics clock controller driver
      commit: 04a485772080bd265b37b0cd6c969e7c1138c027

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269760;
	b=J1zJ2yXkrHsDB6tpeHjD95CIwE6H90Zaeg9uNY1dzBr8+tAtHsbq1g3NSOKEephb9R0k
	 sqQr3S1uDYhnXfz974EWokXBkKiRTpmKidHjA3BBPpDpbYe5C2S/WUVr2yy4e4+JCw4Rw
	 YvKg+yeHwW9LVUwZ+JWDX+RFmi2Pd/cybOmxmwLorWMJI+Gi8CuWvE41eDYW5bBVaW9iE
	 q7wLhlT7oNV0yFHVfOXeyhfVzjntsBQzcV/L2FBWsrnLzwG6n+zfchZE1YEsKk58gbLrn
	 rBlzLzaGSM8GvQ+1AtjmieshtQYCtc68ZOGIc6CpdY3/xB0PGYptg+ovpxZwkxJXivg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eVIXwhAxjZfaT8NSMllFzFJM2K9zYLIDuGcfJQM0j+E=;
	b=da2jXDDyUAEnWpUjtD5TbFCmx85gLm4CAmoWxYCoQKwOGD68FXldRF67ithwIplzXePz
	 2JOl8HBTogZ1rFYhGvPF/J4wOs2+Ps3Yejo7XO+D97zWmnbYeDgCJ53BvuckzWYPQ/j2N
	 sWNTx1H3/8K9L18i7FVOEgekz8pW3cfJWDFosG0Ac9xJe08LdKcfmCpIAmJrsgmbBUcY6
	 8ysxgqpYqo78uL+qoZaS5Em9Nmk4macupB9vLxlvYrOgLUPyEyo5PTZZ/ZejAxSDWpABi
	 lPSk+nu6GZYUZasBNv04rqTPOleh2m9Y8/dK1dc50dtgK1LoK6jXs91mrJyUkvmzeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPafd63q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC2606A69C;
	Thu,  3 Dec 2026 03:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPafd63q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882611F0093A;
	Thu,  3 Dec 2026 03:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269760;
	bh=eVIXwhAxjZfaT8NSMllFzFJM2K9zYLIDuGcfJQM0j+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bPafd63qQvhOZ4bu3NP60438y7Nu9VKBzF9DWHep8TmTw2DfxmCCNNl22vkYIgxhq
	 +zaakWEjK8SZBt9JaV0+9Y2nc4UCbtx0UDQkXlfr7hbo+6H6xGc2/bcpNcFn0nVmwc
	 mwzOHF7FS38RtyOV2blBTcGNwECMn5EtTy1IpGAsX38ClrmtIPPkFeiHsijFhLXPnN
	 WFhk+GwsTbMsteGREFA1YD8wMb0APRsdmxUiqiNS+Q0OoxUMii5HC60RIF0E2ELfbQ
	 z9Vkm/wsffviJXuOhYpIlf11yeddMMthEbk+Un7OQYEzpuz56k4z3IxCqTXk1gCzRx
	 9c7yaNNM8TMjg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: (subset) [PATCH 1/2] clk: qcom: gcc-qcs615: Fix GPLL0 AUX2 parent of CPUSS AHB RCG
Date: Wed,  2 Dec 2026 21:48:47 -0600
Message-ID: <179626972537.564856.10901384943219848611.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126074024.1440367-1-vladimir.zapolskiy@linaro.org>
References: <20261126074024.1440367-1-vladimir.zapolskiy@linaro.org>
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


On Thu, 26 Nov 2026 09:40:23 +0200, Vladimir Zapolskiy wrote:
> The always-on parent data of the CPUSS AHB RCG lists GPLL0 twice, while
> gcc_parent_map_0 describes mux input 6 as the GPLL0 AUX2 output, which is
> modelled by the gpll0_out_aux2_div fixed divider clock, and the non
> always-on gcc_parent_data_0 refers to it accordingly.
> 
> The RCG frequency table has only the XO entry, so the kernel never selects
> the GPLL0 AUX2 input itself, however if a bootloader leaves the RCG on it,
> then the clock framework takes GPLL0 as the parent, and the RCG rate is
> reported twice higher than the actual one.
> 
> [...]

Applied, thanks!

[1/2] clk: qcom: gcc-qcs615: Fix GPLL0 AUX2 parent of CPUSS AHB RCG
      commit: 32aed78d4990b18353e7811608a0ae409442d62a
[2/2] clk: qcom: camcc-sc8280xp: Remove unused PLL2 AUX parent of MCLK RCGs
      commit: c89917243fb82eeb5c7823ed4481793e875e34d1

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

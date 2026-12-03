Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269756;
	b=YPdS9PdSE0FmvFhXkjU24vd7RfHRJtdq38VhKx4kWBRe27LUtkozViySGzZc2SLU2mtn
	 F9wxfdTIqLj855yNDsRUJtpyfdoACygyjeIBE4KFAwuEYX5nkDlolI6kH1OvtDL8PMug2
	 awprtdmAyp1NK0aRIXuBXTg2pTbict1AUfXdck1S2c0cjZWnoW+Tew91FGsKRVlZKbyfK
	 p/oZ97Wfx7AXapEmq/Jjn+ePYJ54OMC2+hDoEbs7pi21KcwdmTt1HlfkfE0Lo/H64P8Ar
	 B54bISgpGcf3G7vi5R3iLA5jD1g16nzUZAH+MMqn79cIe4MJllOgD3a2BpyNgmvsdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sh/UBJG3Y3ZemfvCQBzZrMbbDl0yLsBAStTTmevW+y4=;
	b=I0MIaUe66B8Usvk3VYqdhhS8er7MprPgRVTgacpJ274hpVOU2GEWvKUgp1syNik8iHPp
	 yVLrwLTGKh5rkG/km+rgK0iMguYOx28bgJIyYLH5PayCH2dYbvW1tIReQ1Rc5AZYui8e0
	 mVlIajKhNJQ8pljNE8Zr8r5fXGRAVo9Fp2cOKKZeOzbjZ6BCwZukma+P3zfoLyE5nPBry
	 pZ3/+eIxCS1o8nBpZLEFb/gjalqyeKW2ZgDy3bEILFpOtnEn+6RySsKgH2Xk15MASpBvr
	 UOYNPaBDU2c1pfFqlBq6j2LcJLTxCzBgiWxz2c0fNaaB4NZe2K0z3F87k7uhHbxSQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQe74rl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C3E606A68F;
	Thu,  3 Dec 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQe74rl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5EE1F0089B;
	Thu,  3 Dec 2026 03:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269756;
	bh=Sh/UBJG3Y3ZemfvCQBzZrMbbDl0yLsBAStTTmevW+y4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TQe74rl1MBJJN7dRBEUQyVtUMpuXUAMXFV58szvfKdpmyc31mD7wCzAX61pdBD2sy
	 XfqofcfiRK1TA9wC+UyLIoPCZB0x9YH4ZA3cqChAqqZ2YqYZzZLlo95HADh7/FLyCm
	 otK26sYql5KVE3cxsdm9JPj5vvFT8ggNYZP/OgmMMq5HSTjrIoisF+L69nMVa1eyvK
	 5fIuzdV2wWBiDERTvuHVlnRrO60ovYCO5A2kOEYwS06gmqrnPrJqkRg2q7WVMDVPxz
	 58/ZCt3SCl6GKPD5MPYtCZoXjodbxwW3/N9UFAQXgExtROj5wdEltEOwxYAnCl35y8
	 LkET7zBgfOyYQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] clk: qcom: Add the Molokai GPU clock controller
Date: Wed,  2 Dec 2026 21:48:44 -0600
Message-ID: <179626972560.564856.6518879301036766698.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120-molokai-gpucc-v2-0-e84a0869693f@yahoo.com>
References: <20261120-molokai-gpucc-v2-0-e84a0869693f@yahoo.com>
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


On Fri, 20 Nov 2026 21:22:31 +0530, Venkat Yadlapati wrote:
> The graphics clock controller of the Qualcomm Molokai (SM8845) SoC is the
> Kaanapali one, except for the PLL0 CONFIG_CTL_HI value and three branch
> clocks that sit one register further. This documents a compatible for it
> and handles it in the Kaanapali driver.
> 
> The SoC devicetree that uses it is sent separately in "Add support for
> the Qualcomm Molokai (SM8845) and the Motorola Signature".
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: clock: qcom: sm8450-gpucc: Add Molokai GPU clock controller
      commit: c02aa8190961412c36e79be68a3f19f65d398210
[2/2] clk: qcom: gpucc-kaanapali: Add support for Molokai
      commit: ea3583e498d8b8a5dd46344e7134e6df6dac9828

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

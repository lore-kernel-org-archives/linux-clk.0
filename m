Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685560;
	b=EjHkWQlCQMgj6wP6iAB4NwPwq3gK8sx9yHK/7PR9yCwpBC1ZsWJLJTgxPGuufXShrI2U
	 V4nHDDYmSTkoAqZsK3MMqb9TGKjTMnVjq0HNbuHfyb09GqN9zVPqe3oL3k06e2nDYT4MH
	 p22v9IRid0Z/gy+t5g8VXUS3zVIFqoSzazj5hxVaLT/xPOj0zFD4pRMX9+XaIlu5PDQmi
	 L3SfFlmUM48hNqW7WqiZuiD4FwPJ2nrUS9R5Lw4pRo6WAi6agvJ7UwBu/A7ofJJ8X7V7B
	 WKsLYxymWtOpAXu0CpLiwmQpR+Rhk5gb/QLYubb+Xb7LFlyhB/WMlP/3Vj6EDMhXe9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685560;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7XCGl+qBAEvnoTVni+9vroHFlCI5CPt51lRoItqpjYw=;
	b=1C9jZiRasYMCtwP9Lf6IOEMMDkLzICw3wj32VR9n5vO1fFTTvnrMF0n8EFjl0vi+1mt0
	 0006jGixxejp6oYtORiMOwb3fBG/baKT/EMRIBYpeyAV7mzf0Yp+W8TTfcLRpTEuTcjw9
	 7Q4tWgFmM06Y24gNi+5THaIyyG49TIPeRSo7fk/Bndkb16j/ZVggrupmo77FJZwQ8+niC
	 AZvHU+ksvG38w5MliPytp9q9ELltCQGodf64TvgD79bjfonTe5F4zZoyiARUYJZIp0voY
	 H2G12QTj73ERSZDntjDEgVc5n2WyM6S/yZNcIPvYqsyfQJK/rOyeQ+QxtaHMHk4FNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnUiF2In;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208EF606A6B3;
	Mon,  7 Dec 2026 23:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnUiF2In
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DADFD1F00A1C;
	Mon,  7 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685560;
	bh=7XCGl+qBAEvnoTVni+9vroHFlCI5CPt51lRoItqpjYw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dnUiF2InXR1cBRjvPTg2zoRcNApVpqwSi+SDLbprfQNg3J7pSk5bA/udnzFd/MxT0
	 MHcYngMkcFFwLJVOGtRm+E958O+7IX/hfrE7IM7+RebzlsAgtSEa/+AtSOiDlSPf6k
	 w0TcHvUcWwNTInKOFw6pRd5KV0PcMoZ6yCnbYgC1XMi29dm2afA16AA1/p+L05FAoS
	 GCbVYkh5lvuYnyWahcgYsjdFYtqkGbTLAE8+zRR4Bf/1m6/ycbS+fox9FjqSo6Gm3C
	 zX8MsbwUAWHcs0BZ2S8K3iNVuM2vy5d68wWde1919AfYYzGQ1vqGQPd17fhA0iSsBZ
	 4HBMpQ7azMijw==
From: Bjorn Andersson <andersson@kernel.org>
To: abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	konradybcio@kernel.org,
	taniya.das@oss.qualcomm.com,
	ansuelsmth@gmail.com,
	john@phrozen.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Robert Marko <robimarko@gmail.com>
Subject: Re: (subset) [PATCH v2 1/4] clk: qcom: ipq-cmn-pll: Correct IPQ8074 NSS NoC rate
Date: Mon,  7 Dec 2026 17:18:53 -0600
Message-ID: <179668553351.339392.5621770535039925824.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026120920.1667982-1-robimarko@gmail.com>
References: <20261026120920.1667982-1-robimarko@gmail.com>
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


On Mon, 26 Oct 2026 13:08:12 +0100, Robert Marko wrote:
> The IPQ8074 NSS NoC bias output feeds the GCC NSS NoC clock without
> a divider.
> 
> GCC and SSDK (Qualcomm vendor switch driver from SDK) both configure that
> clock for 461.5 MHz, while the CMN PLL driver reports its parent at
> 416.5 MHz.
> 
> [...]

Applied, thanks!

[4/4] arm64: dts: qcom: ipq8074: Add CMN PLL
      commit: 359e172b746bbdc60805003d3062500642ae7d80

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

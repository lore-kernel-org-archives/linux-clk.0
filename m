Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685553;
	b=nZ2xlEpMymV7scpLtRVlY1ajcmNR3qPcJPRrfPxe9fuAYwAwzQUmrxpIM4ZJC57sPnsm
	 wGUj7nKiyvYHcopTBXseZ2i/Po7T8nzZ0nICfTejEV+79N2ihPGclh5p3+6lj+cWjO8MG
	 HZeCIyIKxTSILZbQKybKh9xQGstr1ugBK49a4U6zK4OF/Bdd9Pkw3SPVShH3ExP5ERlpW
	 GEu3XScOUeBT9ih5uVtiAcJXMCYaxQhynUjlG6PbPMCY3hupdz60x+TBJkd0TZcjz6HfC
	 B2V1PAQfGoLhnuXD8boyAxdr1BdJRAhwdcLg9DDPUk/EVnZmu2rQqWAnrnZLB0jGjbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1vVB5cw8Hvn9UbtkjMDKRj6ECIhDsfprkTA1o2mheDU=;
	b=ceI5ujy9x14fxFBCr2/gARNMHHc05kQzmr4EB+MGFUe37cbnUOsIQF4hKc1YyvcBlqwY
	 eKUf9xcKdQDG2ElzumU9boyZ3rqmn73CET9Cd0fYwNh1LqK1GSqU9TU+/h4mwZ52guxgN
	 qO2qu2n3bGndSZT5u14FMiFw5VyVS2rKIigflT+p8bUPP7nvbWozP27TPMEQM1a+J0ij8
	 ymZN/L1MjAhGDyCRTY79sBd27m34+26WSbwtahcyWSw1f5dd+9ApKUXnUsXWHZI6InnAE
	 hadUlcQsCUzAA4pETctWrIDYqrcbocLO2JEplkDJWQECu2rph1NMr6ytF1C/4aoX+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh0Q3iWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF06260A2600;
	Mon,  7 Dec 2026 23:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh0Q3iWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BECD91F00A22;
	Mon,  7 Dec 2026 23:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685553;
	bh=1vVB5cw8Hvn9UbtkjMDKRj6ECIhDsfprkTA1o2mheDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gh0Q3iWNhGQ6BVxGvS+lyVRJ14y2ORoLP65Dyun3ynOJXnZ44WCyBn08aERIz0UFj
	 6n2lHEtLk8ISS1M424Yese0ad8VH2oFgUAu7znNjv2dodNgu2ym+a/OkVaPp4qvFji
	 eQ90Uk7pEoZXbX7MhI/LZUV64TTSMy0URu1Kt6sBfYF0i+7SGvp3L5a1nlvBSfOm3E
	 4Ain43PfYm9LkULZ63jSxJV/JseQnTPOPj0ozfzy3dxDvBOsTfs+vqXSYectgchLqw
	 ggy3aQYpj3Oh04/RCQ8w3DfE3nc+Dac+cs1QD0NBIoomDDsfmh+emAam6U0JC1eYD7
	 HiLycCbQ1bFHA==
From: Bjorn Andersson <andersson@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH RFT] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
Date: Mon,  7 Dec 2026 17:18:47 -0600
Message-ID: <179668553343.339392.3840001229149982049.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129235626.184587-1-julius@bairaktaris.de>
References: <20261129235626.184587-1-julius@bairaktaris.de>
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


On Mon, 30 Nov 2026 00:56:26 +0100, Julius Bairaktaris wrote:
> GCC_UNIPHY_SOFT_RESET is mapped to bit 0 of 0x56104, which is the bit
> of GCC_UNIPHY_AHB_ARES. A consumer that asserts the soft reset of the
> UNIPHY therefore resets its AHB interface and leaves the SYS, RX and TX
> resets alone.
> 
> The soft reset is the combination of SYS (bit 1), RX (bit 4) and TX
> (bit 5), the same bits that GCC_UNIPHY1_SOFT_RESET uses on IPQ8074 and
> IPQ6018 for the UNIPHY at this register offset. Set that bitmask.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
      commit: 9f023ac08ad540346491798833aa5da23b819a01

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

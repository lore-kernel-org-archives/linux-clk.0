Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585849;
	b=5ZC2JCLzxPs4KmMQSZtgcSmTTKGp5PAnrUv1yFh9BvXDG4xrDz2vCZYcoDtk/NNdYq2g
	 YSJH91Bqugoggvt9FU6atNgixqQS09TSsEpBzfwVBCU2N6ZcFwhkZ4OhgsCKkppHgfugA
	 7VH+3TVCthmx47fKosX3xVqLoNUVf7GbmnS/prJ20rDOxy2YnZ3/xtISSs4dyQyjxvVaV
	 gSN0cbbzpWzt+j6+CO3C4ZLjEUaAYpuEZhE9T9ttfFt6lyvV3IL0xIcD+RpsW0OSs7gMq
	 TAKxgDbM4f/PeqObZ+PpoxRMzTnG0hKnYyBODqyOA4LDF32GOWesWryRh0eQS+mp+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gp61CSb1saqh0pTj2pMTnOQX1qhgrWC5vSEt78nx6Tk=;
	b=kgA2uacGwxZjByUzogyLUc/1cYbZi7dLtmdSs4pc23Qfjezbq6toJ8ta601E8CSoPx9W
	 xoy1NsqoPFwvRyhFxjsFC0wOpNqb/QOZyy6rYnYXpP+WjZQdqaTpYrwzUK59T1EfM7dGc
	 GAUljnwQlHn+QAFwpyIeIHmlUOusCDnVuNk/dwhRRIPo+XlwesP6bT89xO3nh2QXeUF4i
	 QIg2xOidmwvoUnILdCN3/u8pKA2OezpCe91MmXWeb9uO3uPqD9OP5Y3rRSJQftt7Meokh
	 0V5SAdG3NUbhCEzE+giU1MFrsRrUM6abwjGPXnWxMS8BnCHSjGr6J80N0Cbb8SE6AaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLqHRjCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFD4606A321;
	Sun,  6 Dec 2026 19:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLqHRjCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52231F0092B;
	Sun,  6 Dec 2026 19:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585849;
	bh=gp61CSb1saqh0pTj2pMTnOQX1qhgrWC5vSEt78nx6Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aLqHRjCvqS+HLRxzLuqXkXllH6PPuAzB5wmzozChFUcxTTKHYHICpQd0W0TyeJscU
	 HNanZTw3r6m2ZwU8X3I4OwFnTr7PBdhdORdzdTBFDazOAQP8xuCT2mlnqYfYf+rkSj
	 zJ8PjuoSS5yQJmtZPb5jhrOWcYsJdNQ5qpqJA1sIkn1kFK6sTgJZyZasz8xGPYEMHI
	 7gY2CqAsfqFgICjRkyarmC9y5MwZNrXLiX3y/60K/Tn5BPtEIgC4fBeouqHT8QY0yO
	 d5zFMnvt1xt5LlAvfyyWorJ3Fbjg/LIgwUvdIN+NaZ61AMhxFDR3yRxnlaufh8bTi3
	 9alE8U7A2UIVg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Fabricio Akio <fabricioakio@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Craig Tatlor <ctatlor97@gmail.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks
Date: Sun,  6 Dec 2026 13:37:21 -0600
Message-ID: <179658584168.2764422.9541726986794804818.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com>
References: <20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com>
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


On Thu, 03 Dec 2026 22:29:17 -0300, Fabricio Akio wrote:
> The QUP SPI driver sets each transfer's speed as the rate of its core
> clock, and the SPI core takes that speed as a maximum. These clocks
> round a request up to the next rate in their table instead, so a device
> whose spi-max-frequency is 26 MHz is clocked at 50 MHz, the rate after
> 25 MHz.
> 
> Use floor ops for them, as is done for the SDCC clocks.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks
      commit: 4c2e4f42d53e425b90f07dc4c78e7b89aa2e0081

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

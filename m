Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420433;
	b=GkejCZFooCH/NqYxJkIj7Ectu/tHBZNdya/0BGno5V3BZ6qlCQ32Na2u7MR/vaaFL+Ym
	 pcU3ahHJxxK2DDTNGqzL/QgUprOzqcL7Z7+jRriQpKgQgXrU0YnFU1fh0iL5mw1iTvGn+
	 /hOxEHM9Mhj+Y4BghMiA3vRJ96LM5z7bZLwWdLPFJ0Du32sZWhkei/9+aWPfmY4UlqTPf
	 h8Its4DHYTI6QN74rPmGMzijWvlGxRrvdm78DsOYyvyB/qyKLQJKUlFXpq2A7I3aI3qg2
	 2p2zbYr5wX94McMXo/YvNpKUof+QKsscOiRFE4TKdaJauQe2GtlIFRMDqdLoDdyTG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r2dZ/xfwyIVr02vfNMw4MReLXkXwP1HMDf04GF0JxPg=;
	b=s41Xk33L8fb2FTXcNR9rHxfU+UGY4ipJrlPkee+j+vpkIOBrWqudD/71a+pwzr1mn+sc
	 8cNLWItxr0qmszELpsOMMpMfYDLFjGO212AgDNvrfO+idQdv4R1pyaE9dfjOxTgxCClIC
	 ENviaVA4f8koTqvh1HAFbqybe9AXMJwDUfrLymaHEwW+GP/hYZ0U7FR3iK0JGEQ19cm3k
	 vnco/phRWkF4KZgRg6hE+YGYAzK92KGnEIhnbuc3ZIbEXcYtDJ7RGwDepiCLx4fUgDdql
	 Vq2AEXE5Y1WpRrrH4RT0T9JrTWtyOR2HGumQuBFGwZ8VerM5xlNvLGAhFZ82saJYL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSbwnCCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CB7606A6A8;
	Fri,  4 Dec 2026 21:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSbwnCCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26401F00A1F;
	Fri,  4 Dec 2026 21:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420432;
	bh=r2dZ/xfwyIVr02vfNMw4MReLXkXwP1HMDf04GF0JxPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jSbwnCCDUeqyD1FBMoyxsjf/6GALw+4wqkyc4G8cD6M9193inLGOj19vG7D/2NT/k
	 FaN+fhN42RKRXXiUgOY4W/Hq/K4hS8H0j32yX8gd7X7uXi/uTTzlNeQg2SXocB62kw
	 O2Z8it5YV6MpJETDqfj5xdeEcuSd923n338jQTogVxhYuEinB7M3QfUolJ5Qco2kME
	 xSd5/sHmIX+aPPvVeB2v+dYS2uaSIGOcQPfjfYSqQeZ0z6JwZG4pg1TJgq2wKyZWVD
	 /+sQ3/iZMzcZAgDC44wzCEOuf3QDNtjdErHl/S6/DqaD9WxoMXzxOr0bdyWJ7qrZgZ
	 XQetgJYUNfWpw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: qcom: gcc-shikra: add PWM XO512 source clock
Date: Fri,  4 Dec 2026 15:39:54 -0600
Message-ID: <179642032063.1328189.8431164181667337246.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-pwm_clocks_shikra-v1-0-55fc11501821@oss.qualcomm.com>
References: <20261116-pwm_clocks_shikra-v1-0-55fc11501821@oss.qualcomm.com>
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


On Mon, 16 Nov 2026 10:57:43 +0530, Taniya Das wrote:
> The PWM controller on Qualcomm Shikra SoCs is fed by the GCC PWM XO512
> clock, which derives its rate from a programmable divider sitting
> between the TCXO and the PWM core output. Model that divider as a
> dedicated source clock so the full TCXO -> divider -> PWM output path
> is described and the PWM core rate can be configured at runtime.
> 
> Add the clock-ID binding and the gcc-shikra divider clock implementing
> the source, with the existing PWM output branch reparented onto it.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: clock: qcom: add Shikra PWM XO512 source clock
      commit: 5c28b22718acc3360d59caf0867b1dc5c8e796b5
[2/2] clk: qcom: gcc-shikra: add PWM XO512 source clock
      commit: 291a0d56853c62b99e5a12737d3a13014380078c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

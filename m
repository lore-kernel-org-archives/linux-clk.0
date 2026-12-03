Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267063;
	b=TFoLy9qGaymN8JL9/0ji0ncws+B8LENHPlBlb8cjIZ2TESUWQarDf8pKBFvIsVv6MxML
	 7tO93xDZlzFz54GJdjJzxC+jt8GWTK28fKBulmuIYA/S6AJsSrlXtbvMGK35GiUhuLFPE
	 gwyo36DxjG7scPvBKud0IgfoRpSZuPhSnvF5Zw35Wr1pQMT4tWUH8uSm6xjukMCcHl5lu
	 J1nibvvZpXtvwjVCKfTQghbEszWB0uq1Ri4kWXSkKVStxps4XzwKVj5za4LVq17qI4rBN
	 S1zhcCyVwcfepAXv0Kvn31jXAtnRXaxW7OfKMVWhc05vGfCKD5wupLv/6n2BZoiYP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267063;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0ZZv7J6ho35ZGCeLJN6XyZjRD1AwMhSzBsSM2dH1DII=;
	b=yq5tw1Dd0bVH88w6Du/LFpJQgB6YLiwbTz49eXmCs2A96JdkTdqRRpfMHe6Hs9UVXGuh
	 HcnSkEFad+N+YHoAcHhy47IQ9Y1tQQyUOwCeFDtw2Yv3+cBd9UjL6T3UidAQkWU3/nV+U
	 Nc1IzjeqYLaMDCQo703RlZe3YqT/kaaYdi6MSKm3bWgrwHA6ZHjDsDAP0+UhiKyh17MtP
	 VmMQG4s6xKcr6g/5CVLb3NXyK+JfejSuMZkNOn+Jp1E52MSpOlSxKQJeEnab2VNv4Z7ZU
	 yfoAg/JLnZavaBNByTxc2RZ46I4eJw8VBQkkpixOf6V+Jva5AygEx2LZMG5jLozlJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPy1bLlH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4DD606A68B;
	Thu,  3 Dec 2026 03:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPy1bLlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6AC21F00893;
	Thu,  3 Dec 2026 03:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267063;
	bh=0ZZv7J6ho35ZGCeLJN6XyZjRD1AwMhSzBsSM2dH1DII=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hPy1bLlHMMJfIQ9xNxugUBHYjjcQFgj1Q0tIorCh6yeA9OUQsi19tX45eNCSvAgXC
	 JXKm9oR4QfYZvx+W7xdXQFA9/e8F9HhcQaaw4vffuiaUL6ukN05nibkJ9LpC+Mlkoz
	 ZAElbz5zdlOllyGjRMhVZFgTT1sgzSKmHcXq37idPKBxDWUD0TAY3jmDnPS6bIxeux
	 CL0PvaBinjkXZi8cYn4oP0APYWiPZyh/znl8J682slD+poEyNJjTBIsPE2KNPE/1nL
	 lL5jvCrh/hgIJ+fDAAeU/BmuekPwhfMC9uWOAGQf2GjmP3t7r1iR6N3RwkHJ9HP+dx
	 r4cnf7J4frBVw==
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
Date: Wed,  2 Dec 2026 21:03:49 -0600
Message-ID: <179626702960.392760.16112093233277129337.b4-ty@b4>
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

[1/4] clk: qcom: ipq-cmn-pll: Correct IPQ8074 NSS NoC rate
      commit: 26ac51d85cd581b9897e1f1367423cfb3d80db01
[3/4] clk: qcom: gcc-ipq8074: Align CMN PLL inputs with binding
      commit: 526b06fd86baadc4c7f437ef75ae7fdb1bf67b1a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

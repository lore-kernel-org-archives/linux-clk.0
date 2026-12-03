Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267055;
	b=uJwcAO2oMTfy09FA/0m9HDUxsTIXtnypTlrn1qBH9cwksZ54L4iTDBWcroIWNsM+wTW2
	 qUL7uqpitYaoXT+cyZejYji2o+ibJmEWuyVpVmLsxoAu9AUZBA09aWrXxbkBXd09Xcylr
	 Q3uOSzSbAOxtgACnTq2g3QD674k4FdeE1DC24guUPTBecufdsrqBoaD5nPWG0l+rskE9N
	 Llnw1eGOag2S6x1Apvk0H0oIu+U0GQAMKyos6HlxNeTmVE59t7gdFdmg41hCjUKXIEexe
	 fhK51MsdgybjQQAq6TgvVsIcwmVq1qya16kJAJ4De+KwWYBYSbyodlwxtqVaj78fJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SsdHUmTtIdEfilDvkpZcCC/Rqbyo8oAthhA9DgvAEGc=;
	b=2TyJhz1YoXb1lswiaXnHDjW+sdb5FotLaIGjfqM6jeaSTzFR8lbTBvpEcdhThcQygLyd
	 BnL/E7IY0mZhSDtV54T88a6eyIzcKluDjXScRBO/DtglDDp5odbpFyFRB1NPGlsZ39MVo
	 fC1v7U06poKlgrW6vKZWutubeP2rsOlKysmiG/UxAaj396Fw6p0p01u7CN2JsQz4qKvoV
	 PE+daBdIgnvff7ezMxDF4wuoeS+C9z7elw3mySedF6Nnho5nv7KuqFsb0G9iYigz5Vd/u
	 GVfPx+2dOpM2S2U+HDmNe2Ti/gj6RH4w0y+1WqmL6uOtle7vvGE5GZ6hzq41RYQMxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQKa11+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6560606A680;
	Thu,  3 Dec 2026 03:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQKa11+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1AB1F00899;
	Thu,  3 Dec 2026 03:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267055;
	bh=SsdHUmTtIdEfilDvkpZcCC/Rqbyo8oAthhA9DgvAEGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQKa11+qVPS5bkcizgv718yZsW/knvP2RmCyE9YD445I99ZfvFnEvgS+QtRErnts4
	 mIHqGYZ1oVYZonu8nERXDqDHw7JJLtP/M6L5cl5XsWHpBqmM3ZuZRmo/90q3bJ7A3N
	 51RI2FHJZn0qybCtggySTsHX16eSSHPFJLUjuj4U5tp3sNmYOSpoAArqshN1nYqIIk
	 M5XpDUoCOqmGVa80oMqteldn+RShzNWG4KKuQFZhpsskwIbOOS2GJvbd366L4pUukI
	 QKLMC4rekYstphIuj2TOg+zxL6ryVA9PNEymP1TkWLiABV7/QHBwBJy24u6YAAewLq
	 Yihc9qmwGNcGA==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: Re: [PATCH] clk: qcom: apss-ipq5424: Drop unused qcom,ids.h include
Date: Wed,  2 Dec 2026 21:03:43 -0600
Message-ID: <179626703003.392760.2368688258243953776.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123215842.21088-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261123215842.21088-2-krzysztof.kozlowski@oss.qualcomm.com>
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


On Mon, 23 Nov 2026 22:58:43 +0100, Krzysztof Kozlowski wrote:
> Driver does not use any Devicetree binding from qcom,ids.h header.

Applied, thanks!

[1/1] clk: qcom: apss-ipq5424: Drop unused qcom,ids.h include
      commit: 4572aa56b2e55e719c3c2529a1a4386cfb5b243b

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269754;
	b=Mf1mdoTlsE9uHcYbSoF5oia5SYgYw++vqRxOG/u/cuEZoCbmQouSg84/vqhPgAtZs3nb
	 tjNucAVMMAQZTiXN1/XGvdCCFlfFcsuKVTQqMrL+hwNeCldjg8PapKll0buEe/BKg2fIr
	 1rPlWOSiYO4DEaqB4FcX+FDKBTNj2xjFxitfWlsX+uwt3jgWS2YsQgcI6teBJpRv+pkzx
	 Fha4kDDXynBp5fwdCyXYEOQAhbD7I/ohL1lok0sz++kus86Y1yNfE3xwARMczW0o2OeFS
	 LDSK6Kvugkb1+IYGwzKkwK0O3KISNvUaCUzSOO+ZwvHujkoKHONZZYV8RGyeK3g+DhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SyFXC6zIw5m0uc1udZyGZvD/bTdQosG9poNQRcfByAg=;
	b=b9vxLGGDxB3qryG71rqaX3vnRyd4l/ZTLZE8EuOMwfjqj/M59Uxnb3cU37G35fBYJBJW
	 m0Offl4gxv3qnbuss+s5d2749TUzEuzELGwrEEfZwdQ9YH4ztTGE/ADNsNviSgjA9ZKbq
	 gWEkDdcJgMENUlXr2Md3yZNGYEYKR56132J44qeXvDa+RwOJ/PpAOmIk5hJZvBqJ82+xL
	 DCPVWNf5+TFlcgpVdU9zrQNIYHOssebTjE3eif+apZqBJSScheBjTvlF+L/BFLcnC1WwV
	 hNufBGEPzJL/BYzFSDeBroGnCNaVgC4ATdL+pMoesG6/JGKmE7BqpxvIVJ0KyAfn3CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzlema1Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB3D606A6AD;
	Thu,  3 Dec 2026 03:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzlema1Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE5E1F00923;
	Thu,  3 Dec 2026 03:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269754;
	bh=SyFXC6zIw5m0uc1udZyGZvD/bTdQosG9poNQRcfByAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nzlema1Z4CD71u60gVFebopIer3lNL2Mi/QlSBXR42uAtnBsQwaZS+94xE8iZAUVc
	 AT/enqJkEnQUtL0aTLhnHSN0TagsfJD9mRGVeas18AvMtmuP/n4+aJWG687/1cSFAO
	 lDLKiKxFkF/hFGCIO3Uj+YPm0JmMOY3Z2EJYW+4ZKI91kkLmaYKnzsEKgLQgUo7kkP
	 bt07QnCgNxddp4rZpNkiq8WpVAdK70SbTAu/7XcrtEpBZyB4uBzuAuQYVsfdn21n/L
	 i10n6ZECXuVXMMM4/4f/BwEeFoDce5FSW/RQfthRJDgwgG3glZElQKRL0Dvk6ZWWfK
	 ZnQMPBltdRQVg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Date: Wed,  2 Dec 2026 21:48:42 -0600
Message-ID: <179626972565.564856.8177977818665721841.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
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


On Fri, 20 Nov 2026 16:14:19 +0530, Taniya Das wrote:
> The Nord SE GCC provides clocks and reset controls for its I2C slave and
> TSC subsystem. The clock IDs for those resources are not currently
> exported, preventing device-tree consumers from referencing them.
> 
> Add the binding IDs, then describe the I2C slave and TSC clocks, resets,
> and TSC parent PLL in the Nord SE GCC driver.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
      commit: acd27296c4322a6c8fd5ed60fefbb776d787ef88
[2/2] clk: qcom: segcc-nord: Add I2C and TSC clock support
      commit: 2c2061b3ca5e0e9551b40fceb95307e45a256199

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

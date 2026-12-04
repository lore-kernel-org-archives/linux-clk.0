Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420417;
	b=gX4ICARelu4SK3Lt5xNS6TtixM1QAQJnWmzZCyYeSLZED4yDn14UHbpC4v6AE++7vGJ0
	 U6lKdfRaWgC3gJsVERwpYEs5YtO7PXSYZrs+auSclrB1PVf5ZQAxMmkIAYU+ztAzCLkB3
	 dPkO/Ea00zPTrN1y3zAQwdA7CuXXrNsXZdPxzn6+QgfHOOc23+hY82I2XO3+T+yYLxsJh
	 960JBr0JZmGCbtgMYFCq6LLCta3y1Pe5pT7ucCHTbe4BjZYqt4D2kVPwzumEMv/vhkkTL
	 yzcTccOhJtS0UOfc7zGqv0f0898iJSFq+m19RkXsTpThdSVEu+zJwOXN0EIEuFOf28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420417;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TKYuTbBwKof0h/TSzy5S7yq4mEwa+X0b8c1qYSvjaWo=;
	b=uFvuBKecmz3LxYezmPxyL4X1oGZ7UudGW/z0yDafOnzgCrsmiaY0NVENcxsw98k8dMEi
	 UDjy6RSLHToy48+ysW894ykzzXo7YWoBKCWED4mNlV0uSFcZ1FTOnRWG/6O8KCp1c4Da6
	 fUiy1Z0QR5mweLg7juQCjKcoP9LS5HRK805ftW5RqS8Dw17In29xhgx9T+lrt+03MibTL
	 reRjoVI16K5AvgUOfZPpHNA3K7LI+7ijRPnmQYVBchOju3zuOYIOyLdbIX/ozzeW4mOJL
	 QP2nJzlzyLiqmJZJv0hp/P7GR2Jv4EBE1fFLXCSIBJuPbjDHu9AudFZKDiluNL305vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGI0iqG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C53B60A2622;
	Fri,  4 Dec 2026 21:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGI0iqG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAD31F01830;
	Fri,  4 Dec 2026 21:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420417;
	bh=TKYuTbBwKof0h/TSzy5S7yq4mEwa+X0b8c1qYSvjaWo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=VGI0iqG7xpHrItcHvRuOOsMDt0OY4W7eoLYZLRVaWBuq3RZhjOBBxqzJKrAtl9/Wy
	 twaD9aRpSZveORQwAI1Takk03H/Phcc6EZkYfLW7k8fEQhhEKpG6HfuPbAxaUgEpVm
	 MIGQoFDurdKDPmAVcnMpuNpOWQGH5ZlUNrWmmtheTpEHy8ycBEq5J7QFsRzCmBrZDd
	 NR5qK4cKSHm9CnPWJZubEnR1SL7k6dP4buK39Xodcbqzd8BGJ/NLGUvhnwWhuxancJ
	 qQZ6DLH/HS3gI3FXvue7XT54lm0SXfJZbWyRvUu/jcCzOppq2Jz6svLIv6XdAnDIxG
	 8m6wODElk2img==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] clk: qcom: hawi: Constify known static data
Date: Fri,  4 Dec 2026 15:39:43 -0600
Message-ID: <179642032039.1328189.8267728225344467634.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112154357.271072-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261112154357.271072-2-krzysztof.kozlowski@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 16:43:58 +0100, Krzysztof Kozlowski wrote:
> The static 'struct qcom_cc_driver_data' and array 'xxx_critical_cbcrs'
> are already treated by common.c code as pointers to const, so constify
> few remaining pieces.

Applied, thanks!

[1/1] clk: qcom: hawi: Constify known static data
      commit: 672e42ba9c4836daa027a6c06c2e38c60160beae

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

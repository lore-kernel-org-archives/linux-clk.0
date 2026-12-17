Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489891;
	b=frh2qJAdBhie1QY4x/7WRvbSxB5uphI0RbRcR8mOwqamF3jQPYrtjCRbNZfik1MVdfYJ
	 8ZW7dh0xm4XajzC6JbBJBDCOSX7f/WG41o9sAsFQ9RMLXrKb4bpRLx4Aper4x4UUIKTBy
	 3xpj3udbFj1ra08wsIg8JNX2IuSJt+Dr81Dt3u4WqKJdulhLXFVnDBZAy07RzD0T23FLa
	 p+IH/v3FGCsnmHZ0MqrcMHl3Zi8GM++gLB+jNiY3vvEi5eo+HuL2osabSWv9T/Tyjmv0U
	 5bzGFRhAz6j45wBNZ7hnzqhogiX2rNOOz0be8XEk4xHVZM1C2JrjjlcG7mk93dy2q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489891;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=kKiOMfCyfzeG6d0W/S0LD1vLG2cXIAWOHbofRgTLil0=;
	b=Tb/ITL8VM59oUW2EAkG8j3vv9TzCv8XsegOttmGHN9jYqd3vr+18bZPqxnCcKA9Qdxzh
	 TrA2EnRV7rxrnN9BZVKiXsiwG56jv6ND0Pm9W1KdTOgqi+2hVBMWFsq9a1VMJY0sj1eUd
	 +r+4uG9j22X8tJf5pIh4Y8CysRMcdWZfCzVOGV3nbhvjdPW+7iViwN7vHJJaySarbbZAe
	 dlLw4DBOiXaYAd9V7GwynQQhVepK6yAf79Xt724kgXrIzZffTlQ2HD/vMdmPdqc78SQH8
	 kbF2FcSymIW7JpkHOd6P38BbZ0tfG2uTVh8O7cH6mfv3yqVYkQ9vequW8xGsuv9qlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck9dtUBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411DD606A320;
	Thu, 17 Dec 2026 06:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck9dtUBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E311F00936;
	Thu, 17 Dec 2026 06:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489891;
	bh=kKiOMfCyfzeG6d0W/S0LD1vLG2cXIAWOHbofRgTLil0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ck9dtUBFa45Uy0i1GFhgdxMxFWPNHBs2DzN9BOY2n0B40nBWzuAUUike+s28eU3Kv
	 v04NHUsaMROkhTkn4cbPylsYsHMXirhceiKgSVdiI+UfId1S9T0mKpRiRpRZPnXjzJ
	 77Whfxe0w24eAFrIbtC7Po45YiLO/tkaMyMb0OkCTzMC/ikWc8LF+kvqIr0Cqj7w2j
	 XwaYvasnydwEupwVXg+umTRpC9iCwDausqNL8G3Eac3ssH5V3BaLhi+5GdTlyoZO97
	 /wqPdlpF+96xQiDFp36wgbERTWG5i9kqFtSSZJzyf6YoRS27xNhVzYhRb9eGlFbu7x
	 KrR2DYtKjOs8Q==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add
 SM7250
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ishu Brar <patches@brar.si>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, David Wronek <david@mainlining.org>, 
 Jens Reidel <adrian@travitia.xyz>, Taniya Das <taniya.das@oss.qualcomm.com>, 
 Danila Tikhonov <danila@mainlining.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
 <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
Date: Thu, 17 Dec 2026 07:44:47 +0100
Message-Id: <179748988753.16237.6395546553084742552.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:38 +0530, Ishu Brar wrote:
> Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
> (Snapdragon 765/765G/768G) to the SM7150 schema. It has the same register
> layout, input clocks, power domain and clock, reset and GDSC indices as
> SM7150, so the existing header is reused.

If it has the same register layout, then the same clocks, no? Why
devices are not compatible then? There must be some differences.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

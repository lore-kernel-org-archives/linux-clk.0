Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413364;
	b=cSHyl7jcVjY6ULsD/cg5/tMSZh0+BOziiQ35b2sFCPhtgM0X8zxfM62k8y4mItJTqEqw
	 XAYaGss4kUm6XLoMiLnXk3X/MG/NE9Ik0LEnlZBRR3HgoUy1MlbYfyBBAUhEa6jbC+tki
	 KhivOA2yqsbgEDxdLesX6qYFKRliJDnvoUcCgiwSbxtBktjX/QcaY2dIxsZ4s9556kxlh
	 NwiV8RVExiLrrFhD86DhScyzr7QcHuRtW+ls9iK1B+13NMrBnE7RB0d7sb8Nvz+di2nQD
	 5dF1Duedi4mS0OfRVJGZ4E5L8RTSgd4RZ391rECtec2mtCS2qrAFia6p9QbJd3dbg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RR05poC8sEk+1JEHXQpxmJTVQ2BK0NgCtzVIdkG/SqY=;
	b=NSS9aNYOvMnyyUajz1EYWiMH9oeXtbZR4+q2gRKWmiX7JF7sZWe3PCugjRLCb/I21QvJ
	 S+njd4XOUL5X7uedoW4FwEtxM+yrC08YwdWPXslMXKd8+eTka9FgfNULFH+c30XOFcEeu
	 BDW4+QkvZr/Z+KpqbHr4iFzxUKS8AegDBXDSE7r0tFECWeTAZPaOB9J08/UsZMrDPXB8p
	 q/nym8ByoVQNez0KEYqrWJrkuvv+TYkWpeTUp1XaC0h7SXQG6oZ+i6LoGUt9vwe02XRwT
	 zAIbtFr/JX1F3IM27tEds/r07rqUX4fyiW6hgu2cKWxgZqLF3brKqeJLhD0UdbwHudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ARko/GyX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DB6606A684;
	Fri,  4 Dec 2026 19:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARko/GyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227991F01D65;
	Fri,  4 Dec 2026 19:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413364;
	bh=RR05poC8sEk+1JEHXQpxmJTVQ2BK0NgCtzVIdkG/SqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ARko/GyXcv98PNDvK7/SwfFDaw9hsHdtW7n7eQ82IJaHFDfiEgCRM1fY4VEzRv/Rc
	 mnZzZ6lB9kJz+aoGhSHADeBJb9SqfU6ts6YCivV8LNAi2ZS1Gm2ioclmSCUgokuhZ1
	 JhQAaIMYpdvxrpKtTLsHuqmm9w8QUlcE+GlnLHfavJ1J9aA1lR9m4ADzt15WpPx+b2
	 bswUfvlqmWcdE8QwX4CsMCUm/TA8H723/lm19HFn6I86dZMTKSZIhvvdKMO2UcSsnB
	 khoeS0Y+WmOpbKXOHU9yk20zz2DgOWlR+Bsu54O3+J9KnT3+moHfQzA3oIb2m5wnVb
	 +D+1Oh1yanpkQ==
From: Bjorn Andersson <andersson@kernel.org>
To: abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	prasad.kumpatla@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	ajay.nandam@oss.qualcomm.com
Subject: Re: [PATCH v16 0/2] Add LPASS VA CSR HeartBeat pulse clock support
Date: Fri,  4 Dec 2026 13:42:18 -0600
Message-ID: <179641334322.1124094.15015575826868411848.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-master-v16-0-f946e4c2686a@oss.qualcomm.com>
References: <20261203-master-v16-0-f946e4c2686a@oss.qualcomm.com>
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


On Thu, 03 Dec 2026 23:25:19 +0530, Sarath Ganapathiraju wrote:
> The LPASS VA CSR block contains rate generator hardware that produces
> a HeartBeat Pulse (also known as RateGen Pulse). This pulse
> synchronizes the start of the DMAs and Codec Interfaces for the audio
> usecases and can serve as a periodic wakeup source for the DSP.
> 
> This series adds the DT binding and driver support to model this
> rate generator as a clock provider.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
      commit: 0fc82950266029e9f952c0f717713708adf89e34
[2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
      commit: 1068a36a941fb71b383d7dbf77a0234c6af4001a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

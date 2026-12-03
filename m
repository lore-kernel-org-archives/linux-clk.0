Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269755;
	b=O32SHbsDoJtGdc6RXZMaxcj3WsHsm1i+VdFRzsi1BuvCfALsEV4a6L/fBROe4w54Wa56
	 fRLS1wDnDAu6xwh+aqWTcSaMok2+0UiktSRlENa80pEVrwu8P2kNWQfDrSDeYu2ufMZLB
	 Bt0FUj6SP6pol7zcGARWVCyJicHkTQOMOqoqacXmmpXdjA9arO2O+O2I/AbO2mzE//wjK
	 W6+7peluVYvQB1+Qz/hkBjaprO6M+6QRWjBm3SS+I81ia4blKlMjx6ZoZ+b1OT2eRYedL
	 DkEfL2gFP9lazcl3yN0ogcc29wzWbETVGoxtuVYz4mobfcj7eHjTnL4c3y7FmcM9o3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KS08r1efEzw/952NjEydTUYTEBtSwXG7EimE511AcLk=;
	b=WfMTJcxGz6nGZWGp+dVadeLEkVPeMC8N+Z+pl2mMUGqt93m/hgGz11bcNU1o3ZZ0fDGC
	 fk7xj7eDBwmGfTwnbQnC/IDhdmRhxN1uGykMvVsmUmlcbygi8mM7IHWnakuOlfYBz/2by
	 RFSwbTR5Ko+cE3nB/E4WMRC9IVkLjHDJIU9xyKsJOgxPVOvcJYAvOKA+eVG5+wPELVjhI
	 hLlEzZfzR2YRQ5ioH4n8qSqGiYtfJFKMXP74AJFO7W/ZsZyqtUmr1+K1+cyps/B8YE833
	 ConKQFWydE9AGb/37CPmBCpcPEd1Ke7Jf52mqAodoOEcnJQzCxk8wWy88QXTYb/xD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLYVIV+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EEB60A3802;
	Thu,  3 Dec 2026 03:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLYVIV+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 621EA1F00899;
	Thu,  3 Dec 2026 03:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269755;
	bh=KS08r1efEzw/952NjEydTUYTEBtSwXG7EimE511AcLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WLYVIV+Lih2MYPUkL28rfLo6f4IqmlF0NoSuR1MeMdSYlXhB054EKbrI+e+TuUb20
	 m7xvjHFZe5W0Tn7mxzM79SlxP26gwfu7cT0g0hNW6yUnmlTubLYsUdO9V+9o6ZOAZX
	 4EYSGN3dJGfvSvgGkbe+ryDWueNVEwN1kuV96z0h71951RBuoLQTe4R/7OiR6LX4Pw
	 1lzzZNB7Z9y8Z5SLSkboa8JtVa9FGRWBWdmzzFNdNhNWNk+AxDT6SEz/WhVNvdVRqH
	 kc16Lk5OkbuJCXElyHYZRCggC12Og8edlfemYaHxVawmWQOJuoh2zMYbj4dI4VODVP
	 Ixt+ICpilE5uQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Melody Olvera <melody.olvera@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Use retention for USB power domains
Date: Wed,  2 Dec 2026 21:48:43 -0600
Message-ID: <179626972593.564856.15320260596788234086.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110213346.1359-1-tvlad744@gmail.com>
References: <20261110213346.1359-1-tvlad744@gmail.com>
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


On Tue, 10 Nov 2026 23:33:46 +0200, Vladyslav Tymoshchuk wrote:
> The USB controller does not expect to lose its state in system suspend.
> The controller node is a wakeup source, so in host mode dwc3 keeps the
> core initialized across suspend, while genpd still powers the USB GDSCs
> off. With a USB stick on the port, the xHCI comes back from s2idle with
> an SMMU fault and is given up:
> 
>   arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0x669fd3200, fsynr=0x370011, cbfrsynra=0x40, cb=5
>   xhci-hcd xhci-hcd.3.auto: WARNING: Host System Error
>   xhci-hcd xhci-hcd.3.auto: xHCI host not responding to stop endpoint command
>   xhci-hcd xhci-hcd.3.auto: xHCI host controller not responding, assume dead
>   xhci-hcd xhci-hcd.3.auto: HC died; cleaning up
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-sm8750: Use retention for USB power domains
      commit: a884b889eed9b479e77608259a66268a52c41d9c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

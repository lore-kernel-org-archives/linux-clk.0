Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683579;
	b=k7NJ1W4mrubU+MJcjoZ0u0bPvnbEp+W/VGTe/qA016CHixNy9bEfO0u7MO749WkVA3os
	 qvsMN6SDaWc86GuwwOIvfm7V+1Zl3tAIXxDGAKq1ClNy5R6k/HWo/YmRMkamBnrIlZ7MC
	 rV6Tot3ZDcf6tYjokrC8p/sNcUfy1iPdLJjbFax4/S6B1LGhZR2JsFZFvk2JCBiyAEu9L
	 XbBJC3ZoU3dWJSiNoCgaOPF2q//5hrKRl2H3iNOo+uNAQcOneS3MLYLs7/w7Aw/zIkpyp
	 0kQsnrKUafqv/dnXvnhxsSzt7NgLEdpEGRpQUyanowQIfmRlNIJg2okAPvPcZQXdj0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683579;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=RTl3+RxcK5Mp9xMc+5SRjg/8opiJaybAahl+WR6jfWQ=;
	b=evC8Z4q7VIRIzGPsdVYaN6OfXFNGVlK3ksSY3dzj+wswkGJIxjpCvptUNV2UklBehO/K
	 h6YzzT4B70nx+u5h3s6FYctQrqSg7CAil74vbDZ4scNWIMBTKKRUYThccM2PMyeowbgJ/
	 Mhxhuz++f6gh9kO7Md2UVRuYyqihSuD/m+MqL2J0iC8GVkH5768OYW88gCu8FwgD5WDC4
	 7EJnp0LUHO7JYa/6QkPmdd+qhHx6i5KClXUDv8hKpBYwm/TuD8em8nC9t6LXYpuDe5iy2
	 Z0eQY4ALlBikklZw/A0mHWbq/VpXyybRk/Qfn4qjJe9iybR3fvO8st78ln1X/w5yJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=GpCjH+NE;
	arc=none smtp.remote-ip=136.175.108.150
Received: from mail-108-mta150.mxroute.com (mail-108-mta150.mxroute.com [136.175.108.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2B9606A685
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 02:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=GpCjH+NE
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta150.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c9e5240b000b42b.00d
 for <linux-clk@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 02:19:27 +0000
X-Zone-Loop: f3cad0fc65b0295b071196c251ec3086b530773676ef
Received: by filter007.mxroute.com (Postfix) id 4k09cT14vmzWZk2;
	Thu, 31 Dec 2026 02:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=RTl3+RxcK5Mp9xMc+5SRjg/8opiJaybAahl+WR6jfWQ=; b=GpCjH+
	NE4Uz6xI+ZVSaUG7Y7yrS+JehMhmr+cRD+BB6GN7zXwdClmerlfi2B84yDoPoLKiuQk1NbY7z0gwb
	iFpIFgxEmoW07yMsJMC5ONDkF4LP/MpebPtUJwRtbNTPauA0voftLWsTjvcFvHA5LsmoRVyGtIC32
	oDImBmVIcX6BYS5CZgOsp0CYkT52fyBOKZiuy/1QJsKAMreWaatqRPdq1nq+pVMGvMN59Hez3hGKh
	OEJ8xAL6S6PvCd34AMTqf+1sE92C+u+9OuhGqLYRZDYfeRbC1RPwmg50/3WxvsDCfej7QJOCZ3eUo
	dnkiGEfRDCNK9AyZdadQ2/5sXTyg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xj5l7-0000000BpAV-0ShJ;
	Thu, 31 Dec 2026 03:19:17 +0100
From: Dra <oss@bydra.dev>
To: SignKirigami <prcups@krgm.moe>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] clk: qcom: Add the Netrani global clock controller
Date: Thu, 31 Dec 2026 13:18:38 +1100
Message-ID: <20261231021840.36523-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230-netrani-clock-v3-v4-2-d9c833c70099@krgm.moe>
References: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe> <20261230-netrani-clock-v3-v4-2-d9c833c70099@krgm.moe>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev

Hi SignKirigami,

> +static struct gdsc gcc_pcie_0_gdsc = {
> +	.gdscr = 0x7b004,

Should this GDSC use .collapse_ctrl = 0x62128 and
.collapse_mask = BIT(0)?

Motorola's Parrot DT enables gcc_pcie_0_gdsc [1] with a separate
collapse vote at 0x162128, bit 0 [2]. The GCC base is 0x100000.
With VOTABLE alone, gdsc_update_collapse_bit() still updates
SW_COLLAPSE at 0x7b004.

Commit 7e77a3926529 ("clk: qcom: gcc-sm8550: use collapse-voting for
PCIe GDSCs") addressed a similar case where firmware could leave a
vote in place. I see gcc-sm4450.c also uses the GDSCR directly.
Do you know which register the firmware uses on Netrani?

On the two register questions from Sashiko, Parrot [3] has the same
asymmetry as v4. The SE5 dividers are at 0x2774c and 0x28744, and
the QSPI0 halt registers at 0x27744 and 0x28748.

Parrot also uses BRANCH_HALT for all five CLKREF_EN clocks, while
gcc-sm4450.c uses BRANCH_HALT_DELAY at the same offsets. Have you
observed bit 31 change on disable with v4 on portov?

The static frequency rows selected by all 28 clock sources that use
tables match Parrot, as do all 27 reset mappings. I compared the
sources with help from Claude Code and Codex.

I haven't performed any hardware testing.

[1] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce2c479de36e0fb0a4bc036cfd2780cd182/qcom/parrot.dtsi#L2693-L2699
[2] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce2c479de36e0fb0a4bc036cfd2780cd182/qcom/diwali-gdsc.dtsi#L129-L149
[3] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c98d59eec120854b9c68611fdefe/drivers/clk/qcom/gcc-parrot.c

Thanks,
Dra

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267051;
	b=KFYYtqXNdqhLodlL/+b/3fYxQvBwQraA+6EAKQR3BWjn0lHQ6zAmHpsUYfQEtflyPeQQ
	 TKJNxpBabsVMILFDAGGiK2pi4Dc7x2Ap/TkMPmfZcNyTAt/G/amHiSl7SIwfXhvsVh4c/
	 WU/nI6toVRZYmFCWftSzG9Ei1Ep2UBZ+gtfp9K4LnkEqjectOSinuswHVTutjJnCN+27f
	 iTGJ0gHTGQpi7EQ8mnNWwjXUHOFtXtWRzWnrGFQ+DTMjr2drOD3TzJpPZfPSdcaE1gOBt
	 T15H336eYSByLKxDz1r87HpKt4RgDTd1aH1xSlkZnqgkrAddkpGXU5TW6L81jWLMeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NpZ5Y1OqrMjQAHuxBdggno7zFr99Dlg9I4gv/UU3XA8=;
	b=DpNwak+DSufspCq2NUGxMAAr7Y/kQilTpIvOcs/tbqnjwxRw8ANzc4bzZpG1VQkIzMxI
	 Z5mjSku+japu4UQdYI3xKkO+hAowRnucT1CXLPFkZEvvvUorgifayLossWZVVfK8na6wD
	 M+c9O9n6YD8NmPrADeHLtF+L41UKMQPn9XehlLdH7NXKx2SwDoDAz2TqB+3gXdJamObQv
	 B+DjUBxm22ozwSnDUI6E50YjjS9rsi+oefAA5YgGVR2NbiZzcVNb6dBOLHDGVuqZViBQo
	 4ruX3unBcM3vYKYj/Xke8YV3Ovi9N7x80j3thFU70hQdkav6Sp32yTkGHxe9DgPfirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeI24fio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9415D606A322;
	Thu,  3 Dec 2026 03:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeI24fio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B807B1F00A1B;
	Thu,  3 Dec 2026 03:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267051;
	bh=NpZ5Y1OqrMjQAHuxBdggno7zFr99Dlg9I4gv/UU3XA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UeI24fioKNh6bvHYA3GbY9zXkVaGZoyWox7csIXjquiaUkCTbC3HL3IGpORRkZ6uz
	 lp0zGUrGbFVRT9UqdjGoQ34XJAiXutOb8ckiOL998lt1QI+GoI9TBUhYWD4Bq3kdm3
	 ZbD5Ie5UE5sIcYdBKp4CwhufGwpKZxYO5mSjzyKVQbkj4dZ9fU3x0+Y6QioHyQNXE2
	 UbQM2L0QRMwgMhmRILD6GZ6t2o+Yp9wdx8YeVfXIHBuk3UmrmZqWyePC7I6mkoI9jr
	 wWvlfVl6b90qdhRvVnb/jaxob2y41HIlVqQkvCRNX4jYFG8kMvpaA5cHyBgEpfZQj/
	 DJF/2yZ87kSvg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] SC8280XP USB4 clock fixups
Date: Wed,  2 Dec 2026 21:03:40 -0600
Message-ID: <179626703001.392760.15117737249964702162.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-topic-8280_usb4_clks-v1-0-be083a711eb4@oss.qualcomm.com>
References: <20261124-topic-8280_usb4_clks-v1-0-be083a711eb4@oss.qualcomm.com>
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


On Tue, 24 Nov 2026 14:30:15 +0100, Konrad Dybcio wrote:
> This is an echo of the Glymur series [1] for SC8280XP, as it has the
> same issues. Not validated on hw, but matches the docs.
> 
> https://lore.kernel.org/linux-arm-msm/20261123-topic-usb4_clks-v1-0-531ab5635c03@oss.qualcomm.com/

Applied, thanks!

[1/3] dt-bindings: clock: qcom,gcc-sc8280xp: Add USB4 MISC resets
      commit: fe7ca82c6375188fed6f5b550a834fd903795d99
[2/3] clk: qcom: gcc-sc8280xp: Describe USB4 MISC resets
      commit: 7b628f14adffd757dd3a778bfbacc0c453f77977
[3/3] clk: qcom: gcc-sc8280xp: Keep USB4 uC memory powered
      commit: 4e6c474528c2b417468d7d07039c3ea89a28e403

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

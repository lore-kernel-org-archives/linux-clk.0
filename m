Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748431;
	b=qLLU18tXV60ICMRe+OGfv0SSyIi+zyvPeIvTK5BFyqAaZ601B0xsoEg/bTMmnNbqskvP
	 nX4huU97+AVlpT5vjykw8MLuNKFe6uAKzSxVmVcn4+FlMFzCT0PPuU82wgT9Gjv0qk5EE
	 ha29rtBSI9tiiU5/EVmnvP63ptJgbiR07LrdSGWJ+GtD0v1Ln7Eoy+nZWuFdeoCqKlW5J
	 X8s/35RzYjR8D2pJ7FWZMpywdJeKwgogKYeMITNwPqHjdCg/2eYev1wp/kbWKIBmnvlI+
	 snztEFX1zacL/Xyc+3+krVqJG5/Ak3g6HmIAISjgWYoJ/z185kV2Z7kBNuKmeAe//xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJ328y4T75GqlCmI7Nd7BWVQC37T3ntBOkRLFuknL6M=;
	b=rM8jr3vrmf3JHw7etAKvqJce3JqGbvhcGKqIXXozxamWLfL5eXTnEcIUoY27ssMU3SIy
	 wExgc9rQudSz4Rx2ZtbF1IHnxZ6Kv0MVCMLbckHTAEHE+++ThFJ+1O/Rfn+1FAZB1T67j
	 ecPaH6u0jEs5vgGtpNB6LON16jCLnrZgVa/XF6POnNtIG9fpLJb3IhZKwGInEj4L5VjNk
	 tcSToNJ/60wnW7xFS7cA+scXksy0ex7+M7buxxwrMaGKpRPG8FHOmB6EzER4J9FTaSEgE
	 dgstOvZzmx7+3S82O89JY8AxdueT1e64vqtXjDpnYR9rNAlo/ErZ3/UMMjVC01NnQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heKjPs40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3B4606A31D;
	Tue,  8 Dec 2026 16:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heKjPs40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6471F00A07;
	Tue,  8 Dec 2026 16:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748431;
	bh=kJ328y4T75GqlCmI7Nd7BWVQC37T3ntBOkRLFuknL6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=heKjPs409O3c9/CTiL9h+xQAqXt0nqFAA+jyYU8BT7nvvWq3XepXcImtOwXkPnklQ
	 MpiaLGTt/OLhiFTrUXbuQL5RGcayk1bzfhbZ96xSodRxi9jVaMNU2kUfXaGW0d6ICP
	 yd5/r6Z97OUpKzcBI/hmTQq5w7atkFb1qxBoK9hSQOPWdVlXrNx48DwhUohQvUOkxV
	 59pNA6Q4U7iUqFQswJ55VTgdeLfq5yyXiFuUdRnvLYQqilSc+3IAL0ESBrlNNID4mz
	 S92PMy0OeHpsfpdvDYSlD6r19QGqDK8WVGJph6tHs+wtPsxBit41u33Gp1Iwc7mIdU
	 heZYwgW6JkkTg==
Message-ID: <sashiko-outbox-257089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 15/19] pinctrl: tegra: Pass struct device * in clock
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, wsa+renesas@sang-engineering.com, lee@kernel.org
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-15-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-15-c6e928b44ea4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:47:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: tegra: commit message omits devm_clk_hw_register_mux()
  conversion
--

commit e5f671a10c0fab01ff75d3347bc7adfd5381f302
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> pinctrl: tegra: Pass struct device * in clock registration
>
> Clock registration functions allow the clocks to be associated with
> their provider, e.g. to track their runtime PM state. Pass the nearby
> struct device ptr to enable that.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention converting the three calls in
tegra20_pinctrl_register_clock_muxes() from clk_register_mux() to
devm_clk_hw_register_mux()?

Since tegra20_pinctrl_driver does not set suppress_bind_attrs, switching
to devres changes the lifecycle of cdev1_mux, cdev2_mux, and csus_mux so
they are now unregistered on driver unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-clk_=
chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com?part=3D15

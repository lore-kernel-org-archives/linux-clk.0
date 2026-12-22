Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973963;
	b=dKRGOb+WvY5lCSdtlRX8apkMz7+2b/T+x0Xss82T1fiN94Vb6SKgQd5bMrQkgX8BA+n7
	 nuCN2vH9UcudRCM1TVzF7aE5reK8RQq19oU/kb0I8qUpkhQ1178vz5ji19a31LYjKF5bg
	 xelkDOtuT4MgqIbKW8v03C3m239Pz/5L/VnERO53+diWGBbUv4lVzqRtwY6pibAXx6iZw
	 +oGgp2h7H1pSXuveK9zmYM1xCOK9o5I1wRZnOs5lJRR9KJPffjXC7MbLsPtd+QcEpLc/r
	 5kBQozaYCTcP/gMKeCfjNc5VBoqSr1DSb/yZbtvae8r9rKlStgNmIm2ZQF3UCJQSYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cIAp92fd3fXtFPszjOFEGvmQW/mp9bEe1zU8U8V78ls=;
	b=j8yw2WBX74KXII32eEcbfIsBNC9TcAuVRWppi6Ig9vSlpZdLKQVGRH+oAJjaplUz2nvl
	 WmxOoYmzR5R1i+8XWmNYHfULUb4GGs1BQq3ZClAjwvcDVkUQvQvtu+6+hX0UOVYrMrQbK
	 UQyeTHpI6VyeE5ecTRtiQeanGXlumwM0QZQ5j0p3RCKSJimGFyDH3OJvg5xiPLUtas/as
	 yqlOTfmeezojAf3j5Re2F+JAYQyn/hnDDiHIW2izbrTgEFj51wGfcaMPuKEtaNPcc465s
	 HBsNKnB95BfgD/ojY8BNgQKdEZZP8oyO767vdNgmbNFcZG05cvf04H4aFub5JiJkdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N86op6XU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF6B606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N86op6XU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55EC1F000DA;
	Tue, 22 Dec 2026 21:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973963;
	bh=cIAp92fd3fXtFPszjOFEGvmQW/mp9bEe1zU8U8V78ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N86op6XUOtx9tE37qR9neFXz/IJBgwjsR8gfDcOqPmFcm1HyBGktK9CUzV6UJxaRm
	 W6quGwNqxybhGWlQjad4MLYbfGHCH/qaCqha2++u2IXo5KrDkb+uZLohC3+3zmeUlb
	 87Kciuyqt8jYeDMPEZai4vNPNO7BWtZOgB8KE7nUy+s5nEUpg9y9Bu99bGQ2reOjpS
	 WVc/gjBD/+Yxv742jXLWoxbGE1V08oY34stc+i1TAuxt9fD9E9pm93z/PAsFhfYnwB
	 gShV8C8qwpBGRH/RRoRzjZVjauBnNwTQFzkIUBvStL4xQeRP/sdXui1VJLewtFbn0M
	 vXcrgYIXBF/2w==
Message-ID: <sashiko-outbox-285017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 11/13] clk: meson: g12a: enable rate setting for
 vid_pll_div
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-11-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-11-ea35e7707803@aliel.fr>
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
Date: Tue, 22 Dec 2026 21:12:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: g12a: commit message contradicts diff and omits
  vid_pll_sel
--

commit f97529b26182a86a80a771cdcca4a2a147df69a7
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> clk: meson: g12a: enable rate setting for vid_pll_div
>
> Now that `meson_vid_pll_div_ops` supports rate configuration, switch
> `g12a_vid_pll_div` from read-only to read-write clock operations.
>
> Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
> `CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
> independently of its parent clock.
>
> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
> disabled and its "hdmi_pll" parent is enabled.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

[Severity: Medium]
Does the commit message match what the diff changes in g12a_vid_pll_div and
g12a_vid_pll_sel?

The message says CLK_OPS_PARENT_ENABLE is added, but g12a_vid_pll_div only
sets CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE.

The patch also modifies g12a_vid_pll_sel by adding CLK_MUX_ROUND_CLOSEST
and dropping CLK_SET_RATE_NO_REPARENT, which lets clk_set_rate() reparent
between vid_pll_div and hdmi_pll, without mentioning it in the commit
message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml_pll_cl=
ock-v4-0-ea35e7707803@aliel.fr?part=3D11

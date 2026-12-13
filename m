Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171420;
	b=Cxmm5S9qKFRwIuIOauC1reh6Rw5tdaCp7KaQQjY+dv9s7BhyyItI8x0GUNeLmjdsG+rk
	 AOujyke9d5BG3bTTMlp39iNiEqLFmthNNO7ffH89TjOV7Uazu5ilcpVvjdn76+OiFuNct
	 eb1RUfRLBPO5pGozAP5tHfo3DlvIAU5SISt1U9J+5SvLofWLQ7OhAzTNXchLX4+QvfIxL
	 5pC3Lx9XDGwuUpp4ACXb3dbhX84FFUYXYhOoepaRCFjwhqldYO2e+qa3Q2fbUcubCBZqo
	 3tlvNEdQD90RwK8Db6rYu1r+JXJW1NhsAx2/RDfxS5W/1EQAHC35MQvVoEw9FmYFypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HZFc3bg2v5e9fQvV+qkxtqwYi2ymjKKXHsSGLY9xgIk=;
	b=F+5rYIXTapIcmngjO4oxjilNYcmLDHaujk5p/WAB8h0X3fZkwxDKHr/hpFB/Yg1fbq1Q
	 nOkFrwMOuUtM3dcpvek0Im0n+nzXGH7IFm+gE3YRstMr+bgzBqw/AxeT/13jUuFpQuIz8
	 oMN2/B+idhPAFNwKEO882NCV4O5WhExFhXZVKq5bpQWzYcMN/fc4DM+grG+54oJJw1EDg
	 i0zmw+x0oQetOkhTDVvazSYQVnLXF67COrUIuxx3acYiMdiLG09NIefAiN+NABhyVf60G
	 9qcC+9vqUmFOOPfwyaUYYOrrjmH9wXkhP07a8NTX1oaOPUK5YkTUPPsmVoaEzfLYolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd+0ajvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51340606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 14:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nd+0ajvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C813E1F00936;
	Sun, 13 Dec 2026 14:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171419;
	bh=HZFc3bg2v5e9fQvV+qkxtqwYi2ymjKKXHsSGLY9xgIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nd+0ajvpoy7Imj7BlaadC1tNbWSTFf8VWF+ss4Q/xaHNWMIaabAsjgVEDQN078lb4
	 Fno4bICMPPjrGCBfR5F+egHVE5V16RuX+RI6G2wdJeq4H5X9heAjPE59IrOAtQHsCX
	 0SecaX+BfHsRfAy2hannbH+aWojkoBK6YEDU+tD1o/qAHXKiQTHmdwII+ksE9SEWQb
	 69JF89gU0qogBK3Zk9kevxHl9t1AHCMXTXoqaV8ZrWe2IEoCis69zLQjX7wHH9jAML
	 FS1CDbuLEeFRX1AqRHpp+sppm4aknSoQRlUaMtG2kuuU1oRyYVk839S0tsSnwkZlts
	 MBKrCpNDjJPEQ==
Message-ID: <sashiko-outbox-266855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8550: do not park the MDP RCG at
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261213140626.10553-1-zy349931@163.com>
References: <20261213140626.10553-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 14:16:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clk: qcom: dispcc-sm8550: commit message misstates PLL0 probe
  ordering
- [Low] clk: qcom: dispcc-sm8550: missing Fixes trailer for commit
  01a0a6cc8cfd
--

commit a743e18918aded8230909565df4783247379ff8b
Author: Yong Zhang <zy349931@163.com>

> clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
>
> disp_cc_mdss_mdp_clk_src is registered while disp_cc_sm8550_probe() is
> reconfiguring DISP_CC PLL0, so the force-enable in
> clk_rcg2_shared_init() cannot see the RCG turn on and logs:
>
>   disp_cc_mdss_mdp_clk_src: RCG did not turn on

[Severity: Low]
Is this explanation of the PLL0 ordering accurate?

disp_cc_sm8550_probe() finishes clk_lucid_ole_pll_configure() before
qcom_cc_really_probe() registers disp_cc_mdss_mdp_clk_src.
clk_lucid_ole_pll_configure() either returns early if PLL0 is already
enabled, or leaves it disabled in standby.

So PLL0 is not mid-reconfiguration when clk_rcg2_shared_init() runs; the
timeout happens because disp_cc_pll0 is disabled in standby while
disp_cc_mdss_mdp_clk_src still selects it.

> The RCG is enabled later by the display controller and works fine.  Use
> clk_rcg2_shared_no_init_park_ops so registration only caches the current
> configuration instead of parking the clock.
>
> This clock is shared by the sm8550, sm8650 and sar2130p compatibles.  The
> sm8450 driver already uses the same ops for its MDP RCG, where parking
> at probe caused a display glitch (commit 8464e2284fec
> ("clk: qcom: dispcc-sm8450: Fix disp_cc_mdss_mdp_clk_src ops")).
>
> Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
> display works.
>
> This change was developed with AI assistance: the analysis, initial patch
> text and the device testing were done with an AI coding assistant, and the
> submitter reviewed the result and takes responsibility for it.
>
> Signed-off-by: Yong Zhang <zy349931@163.com>

[Severity: Low]
Since this fixes the probe-time parking regression introduced when shared
RCGs started parking at registration, should this include:

  Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140626.1055=
3-1-zy349931@163.com?part=3D1

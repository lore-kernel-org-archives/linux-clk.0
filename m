Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178524;
	b=qGOgDR58niAyzPZCj+deAJlMHPU3ttqm3/XFiqEzuTc6yU+pvIZBY9q1lJ3BpUbtkvtY
	 55iX7+SJJXCPx1i1H8Nm8jv4vDm9K7uWlWaM3b2E5fPxlg9n0nhW7YI5PnYU7g5lh6Lcy
	 To/AcpmfhVi/ynsV5lcuTlWg2HLnulYluJHqNSOg541WuIw+z/VKxEZ+jc256uJ3Uc/7v
	 J3HN04j8JyJ3VJLzUcuYPYd7NK362jVw/hblqVLwJZ5OQBUSf55hDBU6ue4Wwt9Pry0zc
	 zLEHDPkSSTlfIYygPAXT7mSxwfMMbHWXb5gVHRnubz5cFDWNjBLjsA5zIR2bS8mLZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8fn60kXr1TLelbD3e8OC17cPM/a6EOhvon2Zl5vNXZk=;
	b=N6D1L6OprmflDoKOa+fB0+nWdER/EZP6H/8f3hCvphdWOreNawMX3zuXFCju0K+f30sz
	 +m7s0Ieq8i/aHxdy1SvE8lJG4+LGDXokwVQJgcxO8Nek1Gt7mUUlVbWi3H1hZtRPnxnq8
	 oaFt35US0ZWokbpdJVGsClC97o/YmXSkU3gTfgpJPgIw3Tlbmc/e5EQ/M934RaG2Y+VB1
	 r5HJNQarB91Fd8MxiNCGOyi6n8C8MsKP/j/vxnI6kagBloFUAfI00CkkOg+10x/GCl5mG
	 b0ZK/H0ZviX3/G8KOsLBbtSqJBfTRr14xWt8OTtGK8aR5xB5sI3UK3DtElkAKxy9+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcmEeTZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B347B60A3836;
	Sun, 13 Dec 2026 16:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcmEeTZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75781F0156B;
	Sun, 13 Dec 2026 16:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178524;
	bh=8fn60kXr1TLelbD3e8OC17cPM/a6EOhvon2Zl5vNXZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XcmEeTZPu7WFj2ml248u4WPMLd32v6WJLOFouQ0ChJGLrf75AvXMAa5lpmuSALnox
	 JBlyAKAjt3ObDfG/R4JNYrSz06dEglEiwDglX15087w7Tmmt9uHiFlVUvdtbVg0M3R
	 wuy6FwuINNVwuV2DnJRuQdExonng6u2KLo/tVMdiicQzECL2O1nlCbQ3Ozgbrz9zPp
	 b+D/yUrNn/hC2nQ/G9A5zx1dRYMn38+BOvHGHpbJsZQU0gLknR6+Ie5c5t6tVRFrth
	 e2OU5ClWo5M0vpu1ylch/vFFMn9Di59M05u/h6GQEJxqYXpRvgbNkaKNb1MoCKQN+C
	 hClh/vWko9Ckg==
From: Bjorn Andersson <andersson@kernel.org>
To: sboyd@kernel.org,
	Yong Zhang <zy349931@163.com>
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
Date: Sun, 13 Dec 2026 10:14:55 -0600
Message-ID: <179717849306.1234987.9933141799303741221.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213140626.10553-1-zy349931@163.com>
References: <20261213140626.10553-1-zy349931@163.com>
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


On Sun, 13 Dec 2026 22:06:26 +0800, Yong Zhang wrote:
> disp_cc_mdss_mdp_clk_src is registered while disp_cc_sm8550_probe() is
> reconfiguring DISP_CC PLL0, so the force-enable in
> clk_rcg2_shared_init() cannot see the RCG turn on and logs:
> 
>   disp_cc_mdss_mdp_clk_src: RCG did not turn on
> 
> The RCG is enabled later by the display controller and works fine.  Use
> clk_rcg2_shared_no_init_park_ops so registration only caches the current
> configuration instead of parking the clock.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
      commit: db2fdc637d820c3fcd161c1b899aecdf2d8cf218

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

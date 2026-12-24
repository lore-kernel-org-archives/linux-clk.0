Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106443;
	b=eHpvlEf0SiA+kLZiS59T4PmDzGqGLtKWEK8iWvX/XcsOokEE6qTJ/PCkIfMPwhdldk/M
	 usCppWhBJ+5ZEv7aEljGRpLGFJqMbrha1jfK0TZUy5xI7vb4ioYNZQfdvTv4BywBsPFmC
	 kZO0LVN3CaC5vtOx6XEyQSwMvC2MDhIis7eOcTIhopHPkjox41xd+U7S8nuDta+GI9cpD
	 v6tkBTklp7XxsU3ueO+vZjCnQC/GSsQ6P/tHGWOt23cCLIPMLynK/onaFMweEOM813Di+
	 U7/Ld5kAsQKqvIqSbCEIMea8F/RYzA//73BUtZdl+C7DD4VzbeN0bdIu6dnZ69Yybcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106443;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Xqn0k1r4X5PReAcrLRtBQuIEgEUKKc57knvMgvsqTlE=;
	b=zm5wnCoAdxmUF5aL0TcA97Ib+WYSVxDzGZvgr1pnOEHPK6JLQ0uxwe7wcxGqcdLy7Qgz
	 UrXG6qZ7KwNyiHzpG/E7xXEogjRy/HWPmDMfCD/3IZ3SF10NSPoAhqx7DWQqifrJJ9mi+
	 KOTt0/43yvgYjsM+ofNFo73aakjczdMAcEmgKkAyh3wRCnUHf8jvate9DGE5aiCToDOtk
	 t71w25wqANz56NmecaKcdsEVAXKX8X8AxPxcvSh3HXaYof28fKhtIW5HBD6nwPqd0yBSF
	 iErrhKsLCGlbT9NTd4omeeV5spkMtELUdoKuEDmqvRpwL12HHGzaCh8zIf9DThgPzEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev+ZzpLs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F07D606A31A;
	Thu, 24 Dec 2026 10:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ev+ZzpLs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798106443;
	b=gdQOv/XCBzFfYz9m670psew8Q4IODF2DbEcAsFPEqBBgbdwupGN1Mk2cRcjchR5AtsYr
	 EjvAFd9/0Vh1ZpYJd1ysx6USgcGMk1s239LO7lBwiHwlhvFMBZLTLwBHI0VH1+75T+3HR
	 ANRnmruHa39HyPICS2I94XQNkegDr6dvpN9SiUtRkCwhYsUYcZ88Dn9egWr0vegD/ThL8
	 QpMCXI5IycLEKpc2gPWfIZB428LiRz3mKXTAYGYudPzObZjFndjIJ4ul07Tjo4I9LECcM
	 Swze7pGnIntMZgD9+OtDJpbmw+yVlI/22ZUNVhvnOTyiRUTDotFs/BRgdHV8Er62xNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798106443;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Xqn0k1r4X5PReAcrLRtBQuIEgEUKKc57knvMgvsqTlE=;
	b=rsNE+x2LFMrtAXzoOHKkdljMX64RISC+mpvq4XovtzZRuv4AI8Rs4HiDTROZ2Ht/IhVU
	 E/xZl49O5pFpyyd8DyWgqtNcgtUQ3fCXUpYkFwXvPYgKHId4vH7e9JZlOWbPK593x4CC/
	 We+77PUsYWtjZMq4n4+R4QstE1tWhoyKfumLsFrR3DGmpj6HTry3Hh6XcFwRyZpHj7K+P
	 KM8Nb7VJynv+av/kMCURnAco2BIiUcmJMaDyFsBRYA1PH22sey3U/Dj28mL9bg80nbnaX
	 RsOGkYK+daS36jfkBeORh8qCu72bjYAnHVR5cWDq5vuXgbDiTmKebGcd0AqYlGyf3xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BA5D1F000D9;
	Thu, 24 Dec 2026 10:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106443;
	bh=Xqn0k1r4X5PReAcrLRtBQuIEgEUKKc57knvMgvsqTlE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ev+ZzpLsu481fkl5shhLl3BqFUAfRoEgJWVZ8bgLPzkB2A9dkLDeU/cRqr98zR2hD
	 pZir/UQWtHmz0f5MCYmT7eDHuJHMyjDYSWiNwVCOxKCyqYLAZ7CC2gIr/aKX/Ablwl
	 JskpLEj9WIwD+n4nmzGiVtHOjD+9NOSca5TXOpeiKxvamiS3qYD+ykmBi8yNs24xOU
	 b5SjT0mzdFIZYUCAbWAk4eR4oki5Nq/1tL+pSsZo2KgvoeZH55IKmVP1KgXjoWw30L
	 FbwavYDfbzRtlCYIAtIIUJ5vkKddH1pkZg3uL+6CcYlQ34HFdcRPPeijDC2sZ9EL/X
	 zm4tE+n/389Tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEB0757475;
	Thu, 24 Dec 2026 10:00:41 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH 0/2] drm/msm/dpu: qcom: keep display running from breaking
 DSI bring-up on SDM845
Date: Thu, 24 Dec 2026 11:00:35 +0100
Message-Id: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBBA0V+RWWuiI56/IhbKYMQrrQoR/65Yn
 sW9FxjSTAZy7wJNOxteZgfpe1D31dyR4MYZMMBYIoZCkT7Hke0kmtUKFVZRkkUo4xTBNaumlo/
 vV5S/jVUD1ds7gft+AN6SO1xxAAAA
X-Change-ID: 20261223-beryllium-dpu-b3a579521682
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 David Heidelberg <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106441; l=1528;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Fu5kp2DZw3uOdNaUrdvialn6tiP7wuOqBuDxMpj66GQ=;
 b=xsw9D6AMLtXXUO3EmufSLV1OCajLQVhZCPUIAPaKoP6H+CXMeDqP82sB4QdYcfkynihBCjCU5
 5jw8l2oyLM0BWGFGRQIMjP0+YUpLLOHodl7geITxykjIVt6bwsJZGmK
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Reply-To: petr.hodina@protonmail.com

On the Xiaomi Poco F1 (SDM845, sdm845-xiaomi-beryllium) the bootloader
hands over with the display pipeline running: INTF_1 keeps sending
frames to the DSI host and the MDP clock is running from the bootloader's
configuration.

The kernel then sets up the DSI host and PHY under a live stream. Panel DCS
reads fail and the link collects FIFO errors.

Two issues to fix to get the panel working:

 1. dispcc-sdm845 registers the MDP root clock with clk_rcg2_shared_ops
    which parks it on XO at init. That slows down a pipeline that is
    still scanning out. Use clk_rcg2_shared_no_init_park_ops which
    leaves the frequency alone at registration.

 2. DPU does not stop timing engines it did not start. Stop every
    running INTF timing engine at DPU init before any modeset touches
    the interfaces and wait for the engine to finish its current frame.

Tested on beryllium, enchilda, blueline, judyp.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Petr Hodina (2):
      clk: qcom: dispcc-sdm845: do not park the MDP clock the bootloader left running
      drm/msm/dpu: stop the timing engines the bootloader left running

 drivers/clk/qcom/dispcc-sdm845.c        |  2 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 36 +++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261223-beryllium-dpu-b3a579521682

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>



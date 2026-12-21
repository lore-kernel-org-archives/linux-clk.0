Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874792;
	b=O4rlBleqbBacVLjQAYCjw2RWcvdea4Ici3sEB6BqnZ29YlBp3uEXWj6gPbvYNk0ppboe
	 wwlFeRsjq75eGluQtB4OvzzBmRP5YNxmokJe7ot8Gtp+fo0K8jE51qUmQApGO6TGocC1R
	 4hV7PQGk7Og6tSn8jPzXGwKUSWkRMYCGcfpixES+8oMOUbTmGgQIOsQVHMNKIWnTPiY6P
	 3RxgDG36Umu5e5/0GsE6ykEroyfAWpywpFZeJ99tVqFX6EzNzw5Gx6rFAkssVOwtFGOaA
	 GVERmWh1az/VtmrJO1RBnyJ/VUC18LOsMVS8MiFOUvpayq8Q6sEMKa/STRy3Ff+ve6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874792;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YhiAaTGqvyPHWK3ceRvt99ar2yao0GG4k93Ru3092p4=;
	b=DMk+vQ0KvSl8VGa/s/rjTR8uoTIBXORV3T3wcdXVCD+KlF4rgX0d6OQcjciDMkiZk08x
	 qM12kaDvzrzjct8+WW4BUdG+qS9EYhRyjDT9HcJW09N3dS7ICH3izlzjhfaqRUq2h/0EH
	 HHs5z+qi505FfT7s20/jW5ADXML0STHjByrLA/Qxy7iPbElNyNVoO5ytylkj0J2hlrHsI
	 kJs14NFDQLGWL+QeX9WfXCdVMZqVoaNIUgs95UsWmV2uL18cYiJWvPBy98jCnILbq1yan
	 4HduyeWv+12v6iOCcvQ960u30FCggQH1751hiPPIMBg1oAyBVAlWeuunQaDLMhSmIxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwnpFaJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC46760BAC24;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwnpFaJr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797874791;
	b=yCk9T0IJq4Jf0ZwU5Vle1QYzbK5p0TILKu2Hd6z/VoWKqShQjG7Kh7Wk0hlVHhkjn+EU
	 bOsD64jb//gpDL7RBoxM1HrW0K5C0Kc62Ezzj17kBxgCR9uOQhHgJ7Btv16PC3thJX+Lt
	 acsPjbyKhGQNX2/dVYQ5uAv9o1/TdiRSmHNzVyAAUNppklLBCa2lnPCxQGLO9CjJTk9Rb
	 DXWiIcXItjXXA/KBKAcNkK6CQDvtAAkUXW/KmteJFoP6kvxyUSn/wPJgCyazvavf0Esfk
	 sEtdZ7DowcWuWW4ZYVHvSPdqS9SbKDXZurHhQgY0gLwlm8eGcAhCi6PtJpIg+xQ7mXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874791;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YhiAaTGqvyPHWK3ceRvt99ar2yao0GG4k93Ru3092p4=;
	b=tes3tQGIg7c+t4MSaE2D+HDXKpi/E/yjv1kQLPH0YsvBnLU7jHJrouVidCWBMIxs+Czh
	 CpiGFAksDteDzjid0SsiavcunOrYllD//EZElHi5HnNmD5GqCkkKZ0fgXyzlL9oOgbMdw
	 bkYSfhixLkNeXYHJY/cFCkAtjCzhRBKtPl0m2UvvCdZiiC7WwvThnVS3IrIcFL5sff4fE
	 zSjry1p1/H9MPOs+I+2BozMUDDAt/yIVuPfcEJz2NmT7VxpLI8SYphUakzyy9WRj2VS5j
	 K6e9Cc289ZYWc7AMvp96p1q/pshcTVy5J7cn4rodVTT/SYndqWAguRyWTtWCY0lRV1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4955D1F000DC;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874791;
	bh=YhiAaTGqvyPHWK3ceRvt99ar2yao0GG4k93Ru3092p4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EwnpFaJrmup/m177Iz7btODQGGzN9QAtUb8SMUAugKriI54ryhmnVJoAeaxf87nP9
	 DZ3aHQ7YRTvzx6AIaOWha3GcTGkGKoEquuM9mFcRNkF/XHBKhrKBiTLjnFm2/CV6Yh
	 tAzbJZkbPaR9sZIGgtKYI+0Sxkru0F4FwTGvYmn9Uzr7tdrtiohqDikSqeH4OBHJ8n
	 nFv9NaQx1Z2cjyr1/j+vD+ezqTWzZPl1j5pk7s6nFT7opTJA/CqZpAhq+WH+x57MHs
	 oZteKjGAgidbnNjpoiBxkNkztUI/JlIJUQ9JtETCuSfouLXECnwmm8aTGirBRol4Xy
	 jictDyD6YPmjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FBB5563CB;
	Mon, 21 Dec 2026 17:39:50 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/2] clk: qcom: gcc-msm8917: fix Venus vcodec0 clock
 configuration
Date: Mon, 21 Dec 2026 18:39:37 +0100
Message-Id: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBBEf6Xs2UUToq3+inhI4iZdtalk2yKU/
 ruJXgbeMPNWEMpMApdmhUwLC4+pgNo14HubIiHfC4M+6JPSWqEzGL3HQYburFpcKM2C/vUsYak
 NnQnKHAnK/50p8Ofnvt7+LLN7kJ+qsC6cFUKXbfJ9rcbMkdN+sDJRhm37AhM5PgidAAAA
X-Change-ID: 20261221-b4-gcc-msm8917-venus-clks-cae7f84f145e
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797874787; l=1467;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=C3LsEyeN3cXbvoTYmcnDmviaBQa6Iw9uIbV/7Ocn26w=;
 b=p/Dm1ub0ma3/bgxGHOc0iFiJseXDCiy1wg4+PSjkbFbOXzqeAmBaUYiIHfASYU6gjaXw4o0Vk
 HI06kgG6a6bDVbqkdgMDyhGzT0IldX4TNrsMpfb6R0O/MVW8OkJnSAe
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This two-patch series submits two fixes authored by Barnabás Czémán for
the Venus video codec clocks in gcc-msm8917:

1. Use a dedicated MSM8937 parent map and parent data array for
   vcodec0_clk_src so P_GPLL6 maps to selector 2 instead of selector 3
   from gcc_cpp_map on MSM8937 and SDM439.
2. Mark gcc_venus0_core0_vcodec0_clk with BRANCH_HALT_SKIP so enabling
   it votes cleanly while the HW-controlled VENUS_CORE0 GDSC is
   collapsed.

Both fixes are runtime prerequisites for a separate MSM8937 Venus
enablement series (DT binding, venus driver resources, and msm8937.dtsi
node). Because the repository history available locally is shallow, no
Fixes tags are included.

Tested on Motorola Moto G5S (motorola-montana, MSM8937) running Linux
7.4.0 with the separate MSM8937 Venus series applied: /dev/video0 and
/dev/video1 registered cleanly and mpv --hwdec=v4l2m2m-copy decoded
720p30 H.264 to EOF with zero Venus, HFI, or IOMMU errors.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Barnabás Czémán (2):
      clk: qcom: gcc-msm8917: fix vcodec clock parent map
      clk: qcom: gcc-msm8917: fix stuck venus0_core0 clock

 drivers/clk/qcom/gcc-msm8917.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261221-b4-gcc-msm8917-venus-clks-cae7f84f145e

Best regards,
--  
Devon Openheim <devopenm@proton.me>



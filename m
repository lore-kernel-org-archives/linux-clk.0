Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516004;
	b=tBj6oShcF265ZMrIys+8hEmaYw6DT9RGj00VfDVGIW9/iTvW51MH2pIu1U/E+OwrTI3y
	 eYcZ8HL8pE2frUDY7ISkmyn6qVmp/CuyXH42EXOC70KerhqeaXea4h2XibvdgK3gpU0S7
	 XQuBdd/I8KfE/RbK1dnrfh01rUnnK3DMOyY0TSUPKMiAE9/7HQ9Y2tq8dGtFXek3ER5/J
	 xk2JXqCtBhFX/g4TYqsUy56rzWflKKx//inljL2jhNdac7hC1bYpqrZlllGlV58Exl8kN
	 IKdW5Q/VMhj+UD8zDwMbJHXpANiwNPaNanUCcZvfb3Tto/EuuK/BLPBNgLcaajTR7VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516004;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1+DvHzUqNIqwMTD3OTXcwrvaGvZnQm520+e9JItDzBM=;
	b=Gdp0TsT+65YreU+NX0BYQ55nARq4qZeN+vL4dp6j0D2iwF/QiTLi/eWjyO8/wJ8XBvOh
	 NPhmyCAMuon1SyvcuHVXTFmob8CrQPeK8yw5mWThHvgCdoY3WUnAWz4Nt/oV9ycH45lsv
	 pd/jZvJt+7Odu0Aj7gMwJWJvXzVxZkMVvHkbYrRQ01Qza1jJgmi01FIsxkOWXWHh6ayW0
	 eNqJI+qm7AemyJ3PU2T68p3lXVmcVPjNV9Ao0WKIVbKErp8GhMwTdhz4zhPQhbg9QYTIy
	 qhM2Fk27LG4mqklzRrW8onUdJC6NdoUa8lRnXuRRxaPHdv2L8/Rm3TDBak3Kg3ZWPuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdn619IT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ED1606A31D;
	Thu, 17 Dec 2026 14:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdn619IT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516004;
	b=0/S+hBoFhWv2aaRx7aXtMNcmjHblyK8m+ElfqbCrdMx2la6z6xrku5/vgNAyGqZfmY6x
	 dOeEzCfcPWLGIIzWnAPpmbHWQROTEMKhiVPG5Yn6pN2CReJqIxrciWfywulJEbV10DfBW
	 nmSaM9ToLS72FqVI7DqT/IsH4OMwVyGkl4aTMjo6QJXIg1M8hr0F/Z8NDDdASJQLZZpct
	 ZwlK8qFBF4k03YsryEj1pmdRGugZDtpmjgIFEhgjDpn11reXowsDSgOKrXO/30Qh3CcuY
	 Qk2oXerXn995agKbBBvIUkZEbzUb1ciFhrhU4cFCtrQP+56GF9oIipycpYdSj2/g4Nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516004;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1+DvHzUqNIqwMTD3OTXcwrvaGvZnQm520+e9JItDzBM=;
	b=uJv87XwUT2O3C7FkDPlgFtk4OJIjfDjbidW/EpKzlm5xcyBDTW2bdVF+6Ws/S6iplXhC
	 gKvGXRzcoRlODCOZ2mzsHSFPC3cxgiw6wQXh6udyfM6TVZNLTdd87bxONKrDxvAJ5RdD2
	 5A2iXyK7oh+uPa9XmaM9uhq/IvcvuhBQl7ZEqSGktJe9nJNRZVD1Tus8wZd3V2pOzzwCS
	 uV0IEm5HK4o6Sthv7a6bsZ439Gi1Pv1TmaItzQ/stLi16BQV3ljle+R6K7ATeiEOzo/xL
	 o3M5QLzP7zLbFo7rsevcAW5++mkwf8byKQMPb2NAJI+OojUe3Sfqbyp2Py40wFj2KsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 416941F00936;
	Thu, 17 Dec 2026 14:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516003;
	bh=1+DvHzUqNIqwMTD3OTXcwrvaGvZnQm520+e9JItDzBM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wdn619ITY8NIt8gSYpprwyqzWEjqwe4U/Jy9TUSsoNJuSKm2vEkVfwtFd53ZJRTPF
	 YsASYdXS/vOzzzLDfKG2KgneZ3MeXm8mTFRt6JAlJb5iZYAuk+JVpCpnKSsHR+W3to
	 V0ojFn+5aoLGWJLM2/hGaQsfiNk7qO87dICi5OqDms+rFCvUxcXwUJ7+zDH2vTTp8a
	 ty8fGjPNwwZ8LOfDsSKzM/XZn5NpHienofKe1hSvcjw6C1civINp4i6Ji8BnPHiSGa
	 AdWKY+TpDeo7fvYS3dxeKS17duvn8/GjLNOi534w0twPy7Nn/a+n1f2Vjy0iawO4FQ
	 ZXWisJlIiXXhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 937FB54CF6;
	Thu, 17 Dec 2026 14:00:02 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] clk: hisilicon: Add Hi3516CV610 CRG driver
Date: Thu, 17 Dec 2026 22:00:00 +0800
Message-Id: <20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAODqI2sC/32Nyw6CMBBFf4XM2jGdlpeu/A/Doq0FRnmYFhsN4
 d8F3Ls8ybnnzhCcZxfgnMzgXeTA47CCPCRgWz00Dvm2Mkghc5KUokmxZZVRbmNOAm33QJvqk6b
 SybpUsA6f3tX83qPX6sfhZe7OTltpM1oO0+g/+2ukzft7EAkFClXUhc4KY4y6NL3m7mjHHqplW
 b6ETWXOxgAAAA==
X-Change-ID: 20261214-b4-hi3516cv610-clk-c4a9a18e2f83
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516001; l=2059;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=FvRl4lsXvwXw1ZKv3sTzewVcsKaVzTPUv9X9v0OHz/E=;
 b=BBGRACKQY1O37Iv4dREjLMS6zy17H/bHwYg7JiT0K0Y6F0EdIEJCh+H/epZ3qk6lymKcLfvWM
 QQyvW6MYeF3Bb32Nw/zNID5FCAP253rOmoCEgnMcM6m5h1w0XUmTlIa
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com

This series adds the Devicetree bindings and Clock and Reset Generator
(CRG) driver for the HiSilicon Hi3516CV610 SoC.

Patch 1 adds the CRG Devicetree binding schema and clock/reset IDs.
Patch 2 implements the Hi3516CV610 CRG clock and reset controller driver.

Tested on a HiSilicon Hi3516CV610 DEMB board: booted Linux 7.3 into an
initramfs shell over PL011 ttyAMA0 wired to the CRG clock, and verified
the clock tree via /sys/kernel/debug/clk/clk_summary (CPU at 950 MHz,
UART0 at 24 MHz).

Public TRM: https://gitcode.com/HiSpark/Hi3516CV610

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
Changes in v2:
- Drop redundant "bindings" from Patch 1 subject.
- Select COMMON_CLK_HISI in Kconfig so COMPILE_TEST builds include the driver.
- Decouple mmc0_hclk and mmc1_hclk from mmc0_mux/mmc1_mux (no parent, flags 0).
- Replace mutable static clk_hw structs with const descriptor tables using
  devm_clk_hw_register_mux_parent_hws() / devm_clk_hw_register_gate_parent_hw(),
  and set suppress_bind_attrs = true.
- Require external 24 MHz reference clock (osc24m) in DT binding and wire PLLs
  and 24 MHz mux inputs via clk_parent_data.
- Align mmc0/1_mux parent rates and timer01/23 clock names/parents with the TRM,
  and drop redundant CLK_SET_RATE_PARENT flags.
- Link to v1: https://patch.msgid.link/20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com

---
Liu Yufei (2):
      dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
      clk: hisilicon: Add Hi3516CV610 CRG driver

 .../clock/hisilicon,hi3516cv610-clock.yaml         |  65 +++
 drivers/clk/hisilicon/Kconfig                      |  12 +
 drivers/clk/hisilicon/Makefile                     |   1 +
 drivers/clk/hisilicon/clk-hi3516cv610.c            | 458 +++++++++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      |  84 ++++
 5 files changed, 620 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261214-b4-hi3516cv610-clk-c4a9a18e2f83

Best regards,
--  
Liu Yufei <lyf98405@gmail.com>



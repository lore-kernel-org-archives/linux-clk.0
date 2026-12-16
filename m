Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437348;
	b=Z5MhnAli/tCp19PDKzCC+i8supEdyRaWtIbdExdz3qt/0nvos45nv53jQkJOvOZByiTR
	 IKQiJMpWRaiMSoNEMpv03c9JA+aK0j0wxd+1d1JdDh1oDpjiqlnYC3bRo1VhMoqinUZEA
	 A9bD/xvK3Zhe/thki8LL+Rv0eOmf/pUFplkpFVbycJKL3rvOqmjrB86kD72z0H0h8dgq/
	 f8YHqW8toiKH+apaUsUY0yHF/+dGIZ0CXkHgl1kTAcmO4dZzPL50uOr5D8QatbB2uQAkN
	 reEBmCIqwf+3zRdfiv2IxLA7EjAYcWhxdM+OTAMUOsASQCY8G7o3SyLai2ID8HVTLFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437348;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jzZvCK0F2C55DkAPFeoZX8g5KVAX0ie/azNChY2Iay4=;
	b=W4QxJlqFUqSLalkES3Jppz06Jup1AyOlJ35bN2PLb3exC+ArlosEEtes2cJe1U/puWks
	 z4Bpau9dy3OVbwrg0o727GLSQi2dIEORd968p/lLet6NwlA9x4wxv2sXqTL/cBIBKvOLX
	 thvcyXf6kUMv7Aks2YOa+zA652bxlUJrybji8Vbs1djOBzq7QpZwFY4iEOerA7TTT2ytO
	 DckYJRLaAoKjWDoS3eXrYKqgx0JALVWUGZHh7iqhD933kRwbWgV0AZ+qRlxIKRtf9rrn/
	 VHzq4krP8krYxLj+YUX7tuwWLbsaPUHA0CBP3/FXyq5YGLkBl9p9xtFg73Jq2D8RbGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/7r2Ido";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287A8606A31D;
	Wed, 16 Dec 2026 16:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/7r2Ido
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797437347;
	b=n+fvjQ+aNtRX2ziCY0PrIcSTNIQ1gwwPEQMKa1QgeWmj0+mYYwzbXEgeY7XagvXBNSQd
	 pnasTUbSoxE0WA36dzzv+GF+U9GVNT8vsk7c6NFffBId4O+DQ9FvWB2CcqLzQN5Ej78sH
	 NQwFVjdutpq5gkRQk9E6cUDuvN0klQvZfR3ZBx43SXvD1uTw2x2A2yNKkSmAw83WJxOHZ
	 D02e2VZn4+VilMgfFijHvUZy2PXCddNkKgWUiRTNzzd78NiWQYAEGkO1Cm77glPe6fays
	 dK9Bs2WBnEshKPGvVJFU1L7VdnmBqx538mupEudak2/mnPhlYuwPhENByb0esdWL5sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437347;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jzZvCK0F2C55DkAPFeoZX8g5KVAX0ie/azNChY2Iay4=;
	b=HU2QR+r+Tf1SqqEjr1p16LukdXsFx6YPwBScWJrDDoElkxXdH0tZMcTfGuI6+jJFX9UN
	 reF8rxm1ET336QwrL03v/3qWl4HjJkZ4STkWxK1r1+IKCf3CUwONQ5z64P8DGbMZfWnSa
	 r1oAMX00yuAqm6c7JkHYHICzVgqXy5fb6DNg3bshjJUnRImKAKqWUG1WiCRyhkvmEREi3
	 +ho0eT240g2SdgAez6koNUSd0yQSTI1C0KLfizjZDl/cGy5CiG7Xd+KssZx+ydWJt/5LN
	 VxE/BJ+gUBxrlVuhs6a0RPUcctsqYdm6xUl/yg+7HA292NV6A8D56OR17hSmzze2Rkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 644E51F00936;
	Wed, 16 Dec 2026 16:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437347;
	bh=jzZvCK0F2C55DkAPFeoZX8g5KVAX0ie/azNChY2Iay4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z/7r2IdoOV4dASyLUe4MoTdYXnP0sfmkDHFHca4iS7sTq22GW8ASUS3879AcTQ8/L
	 /aGbiWKvJ5P/5Mf9wA01AcET2MEbx8cjQcaxi4T8IzXPINnupbwFIJmSBJDwGQqdq6
	 Wz80PllMJce7o5GjXS4Spczyi/TKNhXum7tfEmM9U9GPhP1iNWqCZf/lUmRPvY+LUw
	 Z6NfgJFG8Gp3wi+8x1uj0AnDkn5pw4Mr2NaRiDhMJxMkmHFghvxoTpLWglVLDQPPc8
	 4kaNVNiHm7+cderunRDwrkEL3uc4GzuMrEhVqG7PYZF81B4AW2hnLAxkj5Vh5QDHRx
	 nj1vACJNtCTBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB9F8547E4;
	Wed, 16 Dec 2026 16:09:06 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Subject: [PATCH v2 0/2] clk: qcom: Add SM7250 display clock controller
Date: Wed, 16 Dec 2026 21:38:42 +0530
Message-Id: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOTQ6CMBCFr0K6tqYtIOLKexgWtExlTAScKURDu
 LsFTVy5/F7e3ywYCIHFKZkFwYSMfRfB7BLh2rq7gsQmsjDKHLQyqWyQB+ck3wuTK+kh1aCzIs+
 UFzEzEHh8bn2X6sM82hu4sJZ8HQSPMQ6Fn61FDj29theTXtV/g5OWSqrCNuBtWR6VPluqac8oq
 mVZ3kWOlvnPAAAA
X-Change-ID: 20261023-dispcc-sm7250-fe31e147540f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Wronek <david@mainlining.org>, Jens Reidel <adrian@travitia.xyz>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Ishu Brar <patches@brar.si>, 
 Danila Tikhonov <danila@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797437344; l=1732;
 i=patches@brar.si; h=from:subject:message-id;
 bh=358K9xD6k8iAFkizcu+OWVenwxIy3wDVRs/RLB+4xco=;
 b=B6EKJ+DlQEttF8sHqxfKEq1DUKrq/8Tf3RKU4Szng2D8DWBW0B0zReeMm+gEC/65OEy2LTz12
 ropfD8mQu33B637OoekzGbxEGPJR6K2o0QWFYR8Kbw+vUnRdHWNyH6s
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si

Add the display clock controller of the Qualcomm SM7250 (Snapdragon
765/765G/768G). It provides the MDSS clocks, the MDSS GDSC and the core
reset.

The register layout matches SM7150, so the binding and header are
shared and the driver is derived from dispcc-sm7150. The differences
are the Lucid PLL and the AHB, MDP and rotator clocks, which take GPLL0
from the GCC. PLL settings and frequency tables were checked against
the downstream driver.

Tested on a OnePlus Nord with next-20261215: the DSI panel works and
five DPMS off/on cycles leave no clock stuck. DisplayPort and the second
DSI link are untested (the board has neither).

Signed-off-by: Ishu Brar <patches@brar.si>
---
Changes in v2:
- Add qcom,sm7250-dispcc to the SM7150 DISPCC schema and reuse its header,
  instead of adding a copy of both (sashiko-bot)
- Set CLK_SET_RATE_PARENT on dispcc_mdss_byte0_intf_clk, like byte1 and the
  other SoCs (sashiko-bot)
- Rebase on the qcom for-next branch, the GCC dependency is applied
- Link to v1: https://patch.msgid.link/20261023-dispcc-sm7250-v1-0-07bdefb99801@brar.si

---
Ishu Brar (2):
      dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250
      clk: qcom: Add SM7250 display clock controller driver

 .../bindings/clock/qcom,sm7150-dispcc.yaml         |    9 +-
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/dispcc-sm7250.c                   | 1018 ++++++++++++++++++++
 4 files changed, 1035 insertions(+), 3 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261023-dispcc-sm7250-fe31e147540f

Best regards,
--  
Ishu Brar <patches@brar.si>



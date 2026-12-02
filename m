Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226880;
	b=tC07fWuzy1/sOygyxf/JhYP7X5qH7zFR3oDsVs6HwOTuR6l2Ii6+7qGKQXzpkVSg5Tg6
	 aDYREufA8f2vCKfjgvXme2a3aDSRMNLI07fnIvzCLgeG181HVQR1J6rSeA8gN9D3/Qinp
	 hBGjWS085kSTPwSfBi4kOuoOHqL+i2I1mJWT8WdMAMHIrFx24GzTbDw37G3cDVnAz6jB5
	 Juqqt2vQEptBQ5p4Se8j2FUBhOO6svBfuon0HmTgR/U2b2lJp0b8EHlZcB3q/8nJmxA03
	 5+WRiXPcGM67c4fF+ySIF5XNJu0JoEDy1j6O30wKDx965EDiq6TLNYqQrEmbUlOytlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=slsn2q6C5Lvn6AXsu5nCK4r/jzEIKhy5LpuFNBh0Ycw=;
	b=WYxTVYL4QPj1llkcgdneW28OBec4s8FOoFziGV7ubCc9ebb2mqO5BH75vrN2I1/k1dSz
	 ldrSIIrwXzY9OgpTCuAYXVqDleqN6U4nPNAuNv6XWsrN6ZUA3Fe5H+Cts8W6LOF3M6Tlj
	 owbss8FH7RoEYBlBghW9VdToSvwmW07Kgkf0Et/JIHgNgNQPZspBLJH6/jiBMxL8Ibo2l
	 0o7o+m88Jyn+GUeBI0gBJQx1aZVqR7YHrECBEKLMCKPRFo4US9ZFFPJDsvhXBrzdCbLHZ
	 pv+jbKR05/+4SmVhb19PJG9YUnCeqcm+8t/RleZsiYnxbaXYKS9wwP8kLWTlU7D7lnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Zj7F2cN/";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A6B606A323
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A6B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Zj7F2cN/
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so12222373f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226879; x=1796831679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=slsn2q6C5Lvn6AXsu5nCK4r/jzEIKhy5LpuFNBh0Ycw=;
        b=Zj7F2cN/EHIZ9DucxqqyoRZlDt3eYSbbd+JVTgRmrD22r8Wijtb4oiC3ON6Jw8mCoc
         /cHXEPPWDmMwWwsPChft1gMIZWpRR32PPq52tY6PjiWUMvFidesW5zTQ3agj7GYMPznX
         sMr+XOAOFApodg0bE4qYze6lr8XfA7+riqqmw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226879; x=1796831679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=slsn2q6C5Lvn6AXsu5nCK4r/jzEIKhy5LpuFNBh0Ycw=;
        b=WM6syW8qTzlhdtKkUZGu/uj9Uj1Ja+aIXNqipqXeW2hD6Lo3nGxW/HNKBaeVHNlFCq
         Ym/V1YySeFQLWU7drskqPUfTdD2Xo3LAg9IhpWBkMTluzkBhHS9ZLSC53YRhhtaqRwJv
         7dUMSW9vYZpGEN6eF5YQWuv5PKJNf9GmMCSwYDWx3NDYs2Up7pw5PzzrTvTakOxCQh7W
         1YMatDBvjCiWIoonpt25V6DhUPX+v12VvT5I7uuRymaQCsa+IrtmnurYQOCCurvegznb
         iUSzxdoVbpnHCQw6TDvflzPoS94U6zUC98+teeQSUk04+udXLtn3a64dpNSlsSZ7tw/p
         FOXQ==
X-Forwarded-Encrypted: i=1; AL+hErFsp+OdCt96oxJZswrKyeM/Lk3FRl6ELpgxjYVIIM7qmME4jSxqPC6EP5ZusHj7Fp7USm1a4lReHx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z86vGv4APMve4ZrGbevYGHKgS7xxCbL6ypX9Ib477xCt5gL8WZc
	IRr2xPUxBKXl+kXks0g6sJ1tT49b80u6m8H7gHH12hWy7KnTTaqX5YY5Fa580Wo0u8s=
X-Gm-Gg: AZFdTZf/WzRbV27RTILMgAgb8Afq/Ru9LE3QtCeB3Ngv9Ntrk9VNgQxeZy9/WDN/sxM
	mEB33ouc6uZ8OtkAWEi2Yc/CCgr5R3QDhWce3m5AA2UluI3/NZWwU9rQGoPL89KfcZ+X2yJygCt
	3UfqyLFgWXTD9kHNX9yfmp9yWUJdXTcyd8zxCi22Z3aina3Bqkl/JRrv7qVYZXPN7+gVZmx/eEh
	7MS76doyUVNRPTJt3+wvjCV3Aijf5ktzFlKf22fbPdR+nGebBpX/jLbaDf+q374c5aNSYq3rZ0j
	x8QmueB0IR2Wx9DI2NtEgpWbtPB09AiMvTwMgTe6Nc0cMXuGKWbqU+58truZEm9ThidVT4kPzGm
	wU+ormq0KEn8BgZnFNOB+5tvd0XLoJXoFlEZ+Rkxp0Nr75CgVsbyo/LrZZNIhEZL2zMfVYk44gG
	gSFKYIp+EPhpjvNZiP8p+Ydlq1cvZycvOp4bPEWNK0PdiGzLu4SD6stOkJ+TDglF+z4pYayu3WU
	ZLnAgb4mQFccXuhkhwwYxu/Bj9qk5rqtKVRc7eBC/VJ1savTfDNOswCPhuDwO/NgUpWvOEriv58
	hYBcfAW5XkiY9bsnXN6UU3FhZWUkcgA8X3rBXLHPDjK3eQK1Z9NldL/3Pft5Kh/ssJHW9GvVZj8
	ISkqLUBrKAnERBfu890LA
X-Received: by 2002:a05:6000:29d3:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4abb400bcd6mr52826395f8f.18.1796226878775;
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 0/2] clk: scmi: fix the i.MX OEM spread spectrum configuration
Date: Wed,  2 Dec 2026 16:54:25 +0100
Message-ID: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

This is a resend of v15 with the collected tags, no code changes.

Patch 1/2 is a fix for 7.3: the i.MX SCMI OEM extension converts the
spread to the wrong unit, so the hardware is programmed with no spread
at all for any valid configuration. Patch 2/2 rejects the
configurations that do not fit in the OEM fields, instead of silently
truncating them.

Cristian replied "LGTM" to 2/2 [1], but without a well-formed
Reviewed-by tag, so I did not add it.

Sudeep, Brian is waiting for an ack from the SCMI side to pick these
up. Could you please take a look?

[1] https://lore.kernel.org/all/avMtgxmGXTbTKG1t@pluto/

Changes in v15:
 - Drop patches 2/4 and 4/4, merged in 7.4-rc1.
 - Rebase on v7.4-rc1.

Changes in v14:
 - Move the fixes first, so that they can be picked up separately from
   the new patches.

Changes in v13:
 - Add patch "clk: scmi: reject SSC configuration out of the OEM field
   range".
 - Rename patch "clk: scmi: fix SSC permyriad conversion" to "clk: scmi:
   fix SSC spread conversion".

Changes in v12:
 - Add patch "clk: scmi: fix SSC permyriad conversion" to fix the
   permyriad to percent conversion in clk-scmi-oem.c, reported by
   Sashiko AI review.

Changes in v11:
 - Add patch "clk: Validate spread spectrum configuration" to reject
   invalid parameters in the clk core before they reach the providers.

Changes in v10:
- Drop patches 1-22, superseded by the generic spread spectrum clocking
  support from Peng Fan, merged in 7.3, so the i.MX8M specific infrastructure
  is no longer needed. This patch is now based on the following commits:
  - ae794aa6e88d ("dt-bindings: clock: Add spread spectrum definition")
  - c86814e70390 ("clk: Introduce clk_hw_set_spread_spectrum")
  - a7f16660af39 ("clk: conf: Support assigned-clock-sscs")
  - 7d98de6ffdab ("clk: Add KUnit tests for assigned-clock-sscs")
  https://lore.kernel.org/all/20260826165611.236321-1-sboyd@kernel.org/

Changes in v9:
- Add 'Reviewed-by' tag of Peng Fan for imx8mn platform patches
- Fix building warning raised by the kernel test robot for patch
  v8, 11/18 clk: imx: add support for i.MX8MN anatop clock driver
- Add patches for imx8m{m,p} platforms:
  - 23/23 clk: imx8mm: support spread spectrum clock generation
  - 22/23 clk: imx: add support for i.MX8MM anatop clock driver
  - 21/23 clk: imx8mp: support spread spectrum clock generation
  - 20/23 clk: imx8mp: rename ccm_base to base
  - 19/23 clk: imx: add support for i.MX8MP anatop clock driver

Changes in v8:
- Drop the patches added in version 7:
  - 10/23 dt-bindings: clock: imx8m-clock: add phandle to the anatop
  - 11/23 arm64: dts: imx8mm: add phandle to anatop within CCM
  - 12/23 arm64: dts: imx8mn: add phandle to anatop within CCM
  - 13/23 arm64: dts: imx8mp: add phandle to anatop within CCM
  - 14/23 arm64: dts: imx8mq: add phandle to anatop within CCM

Changes in v7:
- Add and manage fsl,anatop property as phandle to the anatop node with
  the new patches:
  - 10/23 dt-bindings: clock: imx8m-clock: add phandle to the anatop
  - 11/23 arm64: dts: imx8mm: add phandle to anatop within CCM
  - 12/23 arm64: dts: imx8mn: add phandle to anatop within CCM
  - 13/23 arm64: dts: imx8mp: add phandle to anatop within CCM
  - 14/23 arm64: dts: imx8mq: add phandle to anatop within CCM

Changes in v6:
- Merge patches:
  10/20 dt-bindings: clock: imx8mm: add binding definitions for anatop
  11/20 dt-bindings: clock: imx8mn: add binding definitions for anatop
  12/20 dt-bindings: clock: imx8mp: add binding definitions for anatop
  to
  05/20 dt-bindings: clock: imx8m-anatop: define clocks/clock-names
  now renamed
  05/18 dt-bindings: clock: imx8m-anatop: add oscillators and PLLs
- Split the patch
  15/20 dt-bindings-clock-imx8m-clock-support-spread-spectru.patch
  into
  12/18 dt-bindings: clock: imx8m-clock: add PLLs
  16/18 dt-bindings: clock: imx8m-clock: support spread spectrum clocking

Changes in v5:
- Fix compilation errors.
- Separate driver code from dt-bindings

Changes in v4:
- Add dt-bindings for anatop
- Add anatop driver
- Drop fsl,ssc-clocks from spread spectrum dt-bindings

Changes in v3:
- Patches 1/8 has been added in version 3. The dt-bindings have
  been moved from fsl,imx8m-anatop.yaml to imx8m-clock.yaml. The
  anatop device (fsl,imx8m-anatop.yaml) is indeed more or less a
  syscon, so it represents a memory area accessible by ccm
  (imx8m-clock.yaml) to setup the PLLs.
- Patches {3,5}/8 have been added in version 3.
- Patches {4,6,8}/8 use ccm device node instead of the anatop one.

Changes in v2:
- Add "allOf:" and place it after "required:" block, like in the
  example schema.
- Move the properties definition to the top-level.
- Drop unit types as requested by the "make dt_binding_check" command.

Dario Binacchi (2):
  clk: scmi: fix SSC spread conversion
  clk: scmi: reject SSC configuration out of the OEM field range

 drivers/clk/clk-scmi-oem.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
branch: imx-pll14xx-spread-spectrum

-- 
2.43.0


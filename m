Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128698;
	b=QFAlJoat0ppVV89e+W53Wy4fva29QcKcwVodfNe9408S6eO8IlxWQU5O0ASkCCxIJ8iP
	 PXxNiRWpoX1e/dDrGIWHFKVI2DLEI1DI++MS6l6eeMVYeQhfz8Hh3LMHuzOBKOufxiewY
	 qsCGgvNMmkqy3/6es2QjgTMDrN0wuI1S3GjNkwg9GREV5XE/wtU+Xjwpi+BjbtbX8a3kw
	 YMHnOecpPiMVg7e+Vq5ntpEilLEjUUZqZ+dByflQtav/N4rhj5mn7bVoLy4HD5XCMnkGI
	 k9N9/FNVke5golm+0dvndNyEStsdMylr/qP+8ZbB1X+TLxASy+owtWqlLyFmbm3J7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TPvI6dIUG2oS69axo2UKnqxCFmWW6v6/0nWxmwubA5Y=;
	b=v1QhK9T8mkzLdhDxb2ncZR+UDGGez2XLn6PEi0UvAkpf7PI0BknylhniJccHwfGKldE3
	 0EYdiNSPEZZ6KCJ55/7uypXEpDf1/ZNIgM/D0Z1W6OcU+0mJlzyrZ759WhTMB3CPopQfp
	 hMyb7UOElf0IJ/9DbCmKZtgztO1ZhTE6ASrtokYIPprYeucn1m7jIMVg51/BTLzooLGe+
	 U3L68pShi1rdFYXlj0BmMecs0GB05S4+Z18kjqvjMoCvFquVVN8B0gxe+mdDuzf/hLtj6
	 K2vMhenUzKM3LRnGeS+HGsD1w2GutJ9WkK6dhGAa90xhzFJncqvuLgLYV6dfkVsMgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0UFGZam;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55721606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 12:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55721606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0UFGZam
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so21941450eec.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 04:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128696; x=1796733496; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TPvI6dIUG2oS69axo2UKnqxCFmWW6v6/0nWxmwubA5Y=;
        b=M0UFGZamp1yWfGpgrBaVjsLtjKw0GBMsv2DrX78RMz88YcpyzQqbYSP8iAyAVpVs0q
         fp7Gn9a4Yfz7NM5xtbNIUwJI9aQC4Im3uX91OTHQzWjja262kQ7MYw4NI6m7s4JRRo9i
         pE/okruOXmGLzPyCNhqJSOAEbiyp4hqeJhxfVRMAN0zRtdPIgsXx7IQ0TFBzCxlzTQR8
         zw5H6i4O2MyVRqcs0iWqVEMvkaa0LU5/RWBCrkWcDgt03GauuC0RXQRRFFckEBTHuRW+
         kPjfDwDUkQVdhaMV89jcgSZbshBQ23wqrHCMZrkOzjk4Cwyn8mc61AA9kimqOPAy5Np+
         pZ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128696; x=1796733496;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TPvI6dIUG2oS69axo2UKnqxCFmWW6v6/0nWxmwubA5Y=;
        b=hkkTrEDoAhTWwarY6baUCge7KHE8nafluB4e3IFLzj/8eTjPQlaU+Mb07uf6H528Vj
         HIIvM6yqonoeXu7rPxbMNWE3tkZofG71sjYmm2Ov+JLUCIuAqyl+GDr9MrlZs9Veq7PW
         Dac8SVe+7mAfcyvH6FuOF1jkBKhi9EaWXeZa1+A4qCzolJ2Osak4FOSZKSBS1/QW4jZ5
         2yjXtKd2VlnQMtKNBM71GHKUNs1vIK40TSPadTYk2Y/sG/I7ftwLuRQ+yfn+n5gqP6YD
         Iyq5Iv0GOa3FUFpvmIK1YA3SrWBCN0lG+UObflagErCXDb5zm3qJPxgxr3Ge9QHaO2F1
         vkJw==
X-Forwarded-Encrypted: i=1; AL+hErGBbcLlERdIcJee6prDm8foNGUsH16woLl0vednWAKUviGum5DxQXRoRjDW2SR6NNMi3BXoLUViSbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z85dNzHGLg3UXEUIqR9YLJjTwFPckbMRnkAgX6cN2pYTew/oGZL
	YKo1oc5wjrUUFsJgx0E6fjm0WCSA8xMhiyFVka3WVSMqVze0RKv85J8y
X-Gm-Gg: AZFdTZcTSnb37ycEUWnZX1dduogzrvg/KxQY/9BcW6annHIO2BRfFPpmDsSC1UjtH1Q
	Z8WS1AikhhF6n7V9KHGlNKGc30f4ilRXyOfjAMZ2gZCXN/n3BVZETD26Qxp5ZfH2FKAo+IAMvWg
	rjjL7L6I1XHxfXbLSUuKA75UY3wV10wpJneCZiIh91hQyMRgCxKVxu/hBjsjpzOLrVTI8G0abXP
	FTUOyxa85zBTBorEj5jyxuTQMFmJwDmUrH2QmQBlBqiZj3kk72kLLs6WMSZzoj7o6ap+OeM2YVo
	o5YX0Hyu8Lg596aY5toet2hQOh+OPB9KIgSzvghlhOn/5uEXM0Xlb+I93pkWR2w8rETl75sqWpk
	8hkgWcFBTIkcmUnDK8HVdNmolO1J7wxeVv8BL8xmwonA4h3x6AZirjkFSufcbiDtEjwfRTU6CPx
	zmCiXriVseY4tla+O8oZLQ23hGuu6CoK75SWtRabDEuP3MUBLrvMnPwnIk1hI8Hy0JOtzgie57S
	EzvJ3aYBq9dgs4fIzEXAzhxCQxT9z91O6oBYfjEoJ8bJ247JCRfma/+lmFCZysMpimEF6jRFXZh
	UufQNL8fqKMgW2P8yeLqfGREt39l/WXECAxaRaI7Qn0CWRqYuhRhaWpurAnqzQEVtSG+5FuYIdW
	GLbNg8go=
X-Received: by 2002:a05:693c:600a:b0:37b:4a2b:81a with SMTP id 5a478bee46e88-3863f13587fmr35437568eec.4.1796128696282;
        Tue, 01 Dec 2026 04:38:16 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:15 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH v16 0/8] Add initial support for Qualcomm SM7250 SoC
Date: Tue, 01 Dec 2026 12:37:52 +0000
Message-Id: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKC/DmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDM10FJSSM
 xLz0lN1M1OAAkpGBkZmhkYGhrrFueZGpga6aZZGSUlJqaYWKSmWSkDFBUWpaZkVYJOiY2trAUn
 jypNZAAAA
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=8676;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=mvrsyiycDgZKHJtxd+TDAa31NwAkHHqmJ1aJtyNhU+0=;
 b=Ap9fPrXoW9L1FdkFeHn1zHKNdUW3p/2ZAPMwLPZPV5nO21tGpObL7fxfOkU5wCYH5hB9gxvef
 oQZvxuX6Md6Aw+cu+ju9NqG8ABN1oX9PbRYOlDlItIOGU6Dr4uLwhIE
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

This patchset introduces foundational upstream support for the Qualcomm SM7250
SoC (internally codenamed Lito).

SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
and 6x Silver Cortex-A55) and Adreno 620 GPU.

This patchset is organized as follows:
> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
RPMh clocks/power domains, GCC and cpufreq hardware).
> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
interrupt controllers, clock providers, power domains, and reserved memory.

>-----------------------------------------------------------------------------<
Merged patches:
dt-bindings: arm: qcom,ids: Add SoC ID for SM7250
soc: qcom: socinfo: Add SM7250 SoC ID
dt-bindings: clock: qcom,rpmhcc: Document RPMHCC compatible
clk: qcom: rpmh: Add SM7250 rpmh clocks
dt-bindings: power: qcom,rpmhpd: Document RPMh power domain for SM7250
pmdomain: qcom: rpmhpd: Add RPMh power domains
dt-bindings: arm: cpus: Document Kryo 475 CPUs
dt-bindings: interrupt-controller: qcom,pdc: Document SM7250 PDC

Pending patches:
dt-bindings: clock: Add SM7250 global clock controller
clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
dt-bindings: thermal: lmh: Document SM7250 LMh
thermal/qcom/lmh: Add support for Qualcomm SM7250
dt-bindings: firmware: qcom,scm: Document SM7250 SCM
dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
arm64: dts: qcom: Add SM7250 devicetree file
>------------------------------------------------------------------------------<

Changelog [v16]:
[PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Make flags unsigned int
> Wrap the commit message lines to 72 characters
> Rename mapping arrays to cluster_cpu0x_map

Link [v15]: https://lore.kernel.org/linux-arm-msm/20261116-sm7250-v15-0-6acbb232fef8@gmail.com/t/#t
Changelog [v15]:
[PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Update the patch to fix apply conflicts with Linux 7.4-rc3

Link [v14]: https://lore.kernel.org/linux-arm-msm/20261106-sm7250-v14-0-7d167e993f9c@gmail.com/t/#t
Changelog [v14]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v13-0-355b65c6f764%40gmail.com

Link [v13]: https://lore.kernel.org/linux-arm-msm/20261104-master-v13-0-355b65c6f764@gmail.com/t/#t
Changelog [v13]:
Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v12-0-57fbe9eef978%40gmail.com
[PATCH v13 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> Switch to match data mapping instead of hardcoded 4-4 cpu configuration.
[PATCH v13 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
> Add 6-2 cpu configuration LMh support for SM7250 SoC.
[PATCH v13 8/8] arm64: dts: qcom: Add SM7250 devicetree file
> Place the nodes in acesending order.

Link [v12]: https://lore.kernel.org/linux-arm-msm/20261104-master-v12-0-57fbe9eef978@gmail.com/T/#t
Changelog [v12]:
[PATCH v12 1/6] dt-bindings: clock: Add SM7250 global clock controller
> Move dt-binding definition to qcom,gcc-sm8250.yaml. The device tree
schema of SM7250 matches with SM8250 for clock-controller node.
[PATCH v12 5/6] dt-bindings: thermal: lmh: Document SM7250 LMh
> Add LMh compatible.
[PATCH v12 6/6] arm64: dts: qcom: Add SM7250 devicetree file
> Remove cluster wise sorting of cpus.
> Add LMh node.

Link [RESEND v11]: https://lore.kernel.org/linux-arm-msm/20261029-master-v11-0-2c29e382162c@gmail.com/T/#t
Link [v11]: https://lore.kernel.org/linux-arm-msm/20261016042432.824-1-sreeshankar0910@gmail.com/T/#t
Changelog [v11]:
[PATCH v11 2/5] clk: qcom: Add Global Clock Controller (GCC) driver
> Drop hw_ctl clock branches
> Populate default values for GDSCs

Link [v10]: https://lore.kernel.org/linux-arm-msm/20261015051926.13752-1-sreeshankar0910@gmail.com/T/#t
Changelog [v10]:
[PATCH v10 2/6] clk: qcom: Add Global Clock Controller (GCC) driver
> Update .halt_check and .ops are per the review.

Link [v9]: https://lore.kernel.org/linux-arm-msm/20260901092447.3028-1-sreeshankar0910@gmail.com/T/#t
Changelog [v9]:
[PATCH v9 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v8]: https://lore.kernel.org/linux-arm-msm/20260901070717.20513-1-sreeshankar0910@gmail.com/T/#t
Changelog [v8]:
Same as v7. Resending the full patchset as v8 due to a transmission interruption during v7.

Link [v7]: https://lore.kernel.org/linux-arm-msm/20260901064357.20055-1-sreeshankar0910@gmail.com/T/#t
Changelog [v7]:
[PATCH v7 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Fixed missing (struct device *dev) in gcc_sm7250_clk_regs_configure

Link [v6]: https://lore.kernel.org/linux-arm-msm/20260824150156.1310-1-sreeshankar0910@gmail.com/T/#t
Changelog [v6]:
[PATCH v6 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Make all clk_init_data instances const across the driver.

Link [v5]: https://lore.kernel.org/linux-arm-msm/20260824130437.2771-1-sreeshankar0910@gmail.com/T/#t
Changelog [v5]:
[PATCH v5 13/13]: arm64: dts: qcom: Add SM7250 devicetree file
> Reformat multi-entry phandle lists (domain-idle-states) to '<&a>, <&b>'.
> Reformat multi-entry tuples and string lists (qcom,pdc-ranges, qcom,tcs-config, reg-names)
  to one item per line.
> Enable QUPv3 wrapper globally by dropping 'status = "disabled"'.
> Move compatible property to first.
> Remove clock-frequency property for timer.

Link [v4]: https://lore.kernel.org/linux-arm-msm/20260821154030.2514-1-sreeshankar0910@gmail.com/T/#t
Changelog [v4]:
[PATCH v4 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Update .fw_name with .index
[PATCH v4 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added missing capacity-dmips-mhz and dynamic-power-coefficient for cpu@300
> Added power-domains for cpus and apps_rsc

Link [v3]: https://lore.kernel.org/linux-arm-msm/20260821081125.4522-1-sreeshankar0910@gmail.com/T/#t
Changelog [v3]:
[PATCH v3 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> Updated the way of registering critical clocks.
> Made some more clock critical.
        GCC_VIDEO_XO_CLK
        GCC_CAMERA_XO_CLK
        GCC_DISP_XO_CLK
        GCC_NPU_CFG_AHB_CLK
        GCC_CPUSS_AHB_CLK
        GCC_NPU_BWMON_CFG_AHB_CLK
  These clocks are flagged as critical in gcc-lito.c

Link [v2]: https://lore.kernel.org/linux-arm-msm/20260819152545.3934-1-sreeshankar0910@gmail.com/T/#t
Changelog [v2]:
[PATCH v2 12/13] dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
[PATCH v2 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> Added SM7250 cpufreq hardware

Link [v1]: https://lore.kernel.org/linux-arm-msm/20260818080754.4362-1-sreeshankar0910@gmail.com/T/#t

Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
Sreeshankar K (8):
      dt-bindings: clock: Add SM7250 global clock controller
      clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
      thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
      dt-bindings: thermal: lmh: Document SM7250 LMh
      thermal/qcom/lmh: Add support for Qualcomm SM7250
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM
      dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
      arm64: dts: qcom: Add SM7250 devicetree file

 .../devicetree/bindings/clock/qcom,gcc-sm8250.yaml |   13 +-
 .../bindings/cpufreq/cpufreq-qcom-hw.yaml          |    2 +
 .../devicetree/bindings/firmware/qcom,scm.yaml     |    1 +
 .../devicetree/bindings/thermal/qcom-lmh.yaml      |    1 +
 arch/arm64/boot/dts/qcom/sm7250.dtsi               |  803 +++++++
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/gcc-sm7250.c                      | 2278 ++++++++++++++++++++
 drivers/thermal/qcom/lmh.c                         |   74 +-
 include/dt-bindings/clock/qcom,gcc-sm7250.h        |  163 ++
 10 files changed, 3327 insertions(+), 19 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm7250-f92bbbe58dd9

Best regards,
-- 
Sreeshankar K <sreeshankar0910@gmail.com>


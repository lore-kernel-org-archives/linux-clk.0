Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609822;
	b=PamWYPhEaXo0UgWRK/rL5JgrdLQmDKz3/Y/mAzoyf/SmInIElv+BAunWpoJbpmxkaZTv
	 lIfzCdWWFJ1DWfeB9EMTOcEwIFMK91ptw4MnqU+9uBfXmP0MwZuBpVw/NwMg662hCc2NX
	 sM/TV04+qJ3cNEfgpfk9R65+1Vxzl/f4j/zcLEL1cSTZy4TYGl2EEOsxx8NaIfvz3kStD
	 BvfOeaWYmRiYf/bMSQGMhmgv/+He6zG5dyr6s71zSuNOZ5kJ+47MvW1l0hh3wWC+EYREZ
	 Pwa92tlFuKOU0K+dQC1YMh2hI2LK9wxYoZm93y8SVc14UHQ6hazKN2MgP22HxeB0sOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609822;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PxZOA2HrdyjfkQuddZ3dtSiO4aDmbkg2gbPB7WGh1CU=;
	b=Xms79J1ZvaqTHxoXLSyxXxqYm35Gyn365KK72jQaIOGhdTuBkrBweqdphH93dG6/HCXm
	 U4K73TP90Kefy/7m1UxNarjbhGwVtkPfdtULjPyBbqpfUOWq7oAXybA8semRyd0xt0xN5
	 QzC2FTFAshw6kLsCS9/4MdiJ0IjPyeFQ6c8BFolqcNPx+IzcQtGWeRKfwsOw9l55tpHW/
	 JuaFsKab5BmzHteVhwxE90L8ePfnFDTSsgeahPF8WvMQHw/etfN7yz1gUwYNHKq11lkcN
	 VGJeQZ8aEN2tAt66kodDwy+5zXObTVcpPJSFL9cRe24Kut+bkX7dAIHXk9YCw3+Y89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7CA8606A335;
	Wed, 30 Dec 2026 05:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CA8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from [10.42.0.96] (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 41575818;
	Wed, 30 Dec 2026 11:20:10 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
Subject: [PATCH v4 0/4] Add Qualcomm Netrani clock support
Date: Wed, 30 Dec 2026 13:48:20 +0800
Message-Id: <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE1C/buKWFQNBilpEYm4u2L5L
 d67wJJhslB6Fxg62PKiHWLfAzVI3RNy6wwiEGkYigQ1bUZqRjUvasIjwkw0MkqLNss7Apethjo
 +v2VV/7Z7M5La3g/c9wO9De/kdAAAAA==
X-Change-ID: 20261125-netrani-clock-v3-72ba369d78fe
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, SignKirigami <prcups@krgm.moe>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dra <oss@bydra.dev>
X-Mailer: b4 0.15.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3711; i=prcups@krgm.moe;
 h=from:subject:message-id; bh=gBrWS15XXVJZ0XMKs5vtX/zRN4/BSWqSPFPOSAtncKg=;
 b=owEBCQL2/ZANAwAIAV0dOJt2umJjAcsmYgBrNJs9X4Gx5u09Ra49n0U4p64kSOoph6ai0dhG0
 maUCvsKDzCJAc8EAAEIADkWIQRSClJ2zjncUdNU0FFdHTibdrpiYwUCazSbPRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDIACgkQXR04m3a6YmN6Wgv/YFsgJ/WDCiz2lhYO6VRaOOKZSslYRPE
 DHwWBq7Yp5ZFx1SW/km73ysCM4aiu7gPEkj9j4q3V0xaf2HH/W2H97idAuz8BWzuSecha7uPYpe
 gjuejinE8gWl5J73n8wmFbEBuhRxtZbwFHcqrFNRP++femt/3mYeeNpcStnzNI2rvZ/K/+RTUXk
 koRWTtSWgqFiUeSwcReLLbEQRz3vp9YseX2hjJIn5wfdjkgNlcFerqmo3lAsW386Q49s3oAhj14
 WL3MlEXThcu8TbHO7VA8J4eHQea+5qjby0rt8RE//6q7THtTb3onvd/QwGnl1VpOlvd5i/aWyeb
 y/K2EZmhDcD+QhY/1xsQXslQ2agdha3xEQ8zRz+SMPQ1Zy5ao2nN+nJ/VdP5Wn5RHCEpcCvWtQ6
 5n7rukSL3zJGRZgEIgC6VbKsnHa5LUAjE5iEdgdrNsu0Z3GGUiFQoe/ufu4UFMSeRksk4QNGbCz
 Gw97W7+FfHMKxBp8Lj77jjIg/eT1jrk
X-Developer-Key: i=prcups@krgm.moe; a=openpgp;
 fpr=520A5276CE39DC51D354D0515D1D389B76BA6263

Add the RPMh clock data, GCC binding, and GCC driver for Qualcomm
Netrani (SM7435). The implementation follows the existing Qualcomm clock
controller infrastructure.

---
This revision is a resend of following patch series:

https://lore.kernel.org/all/20261228-netrani-clock-v1-0-72194960bb04@krgm.moe/

It uses change-id of former netrani clock v3 series. The change-id of v3 series
is wrongly modified by me, so it is different from v2/v1 series.

Changes in v4:
- Drop the GPLL1 parent from the GCC parent tables and correct the UFS
  PHY ICE core parent map and frequency table.
- Use regular mux operations with BI_TCXO as an alternate parent for the
  UFS RX/TX symbol and USB3 pipe clocks.
- Use the QUPV3 SE0 frequency table for the SE1 clocks on both wrappers.
- Correct the halt checks for the clkref branches.
- Set bit 20 in the camera HF/SF AXI and video AXI0 branch registers
  during GCC configuration.
- Correct the GCC binding description of the PCIe 0 pipe clock input.
- Drop the GPLL1 parent from the GCC parent tables, correct the UFS
  PHY ICE core parent map and frequency table, and reuse the corrected
  table for the UFS PHY UNIPRO core clock.
- Link to v3: https://lore.kernel.org/all/20261125-netrani-clock-v3-v3-0-9b19d320f422@krgm.moe

Changes in v3:
- Correct the GCC binding description of its differences from SM4450.
- Use PHY mux operations for the PCIe, UFS symbol, and USB3 pipe clocks.
- Use shared RCG operations for the USB master, mock UTMI, and PHY aux clocks.
- Add the missing GPLL1 parent to the UFS PHY ICE core parent map.
- Keep the camera sleep clock enabled through the critical CBCR list without
  registering a duplicate critical CCF clock.
- Enable runtime PM for the GCC controller.
- Use DT input indices for external clock parents.
- Require the XO input for all RPMh clock controllers.
- Reuse the QUPV3 SE5 frequency table between both wrappers.
- Drop the Reviewed-by tag from the GCC binding because its description
  changed.
- Link to v2: https://lore.kernel.org/all/20261125-netrani-clock-v1-v2-0-9ef014e71737@krgm.moe

Changes in v2:
- Define and require the GCC parent CX power domain.
- Number all three GCC GDSCs from zero and add the PCIe GDSC.
- Correct the six RCG parent maps, data tables, and parent counts.
- Fill the previously sparse EMMC and video AXI reset entries.
- Add both QUPV3 SE5 roots to the DFS clock list.
- Keep the registered camera sleep clock enabled as critical.
- Write the video AXI PMU-disable configuration to its actual register.
- Use the common Qualcomm clock controller probe and configuration helpers.
- Retain the Reviewed-by tag on the unchanged RPMh binding.
- Link to v1: https://lore.kernel.org/all/20261124-netrani-clock-v1-v1-0-ce10cedbfa4b@krgm.moe

---
SignKirigami (4):
      dt-bindings: clock: Add Qualcomm Netrani GCC
      clk: qcom: Add the Netrani global clock controller
      dt-bindings: clock: Add Netrani RPMh clocks
      clk: qcom: rpmh: Add Netrani clock resources

 .../bindings/clock/qcom,netrani-gcc.yaml           |   84 +
 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 drivers/clk/qcom/Kconfig                           |   11 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clk-rpmh.c                        |   22 +
 drivers/clk/qcom/gcc-netrani.c                     | 2764 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,netrani-gcc.h       |  185 ++
 7 files changed, 3068 insertions(+)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261125-netrani-clock-v3-72ba369d78fe

Best regards,
--  
SignKirigami <prcups@krgm.moe>


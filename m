Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516524;
	b=orwKz04bRaOm1ab1IRmCOmDGAcl1SD3M9QE4TcGJQsCU/+Ck5NN4XpTVF2A7Rvdewj2P
	 a24GZv3KIYs9vrBnP1YAJ+GDNTQesbizlwL/8XqlZImYiyhopmK5EKyaWooZmbFosm9ql
	 KjS63edJoLnhshqFmw9OIHEr32Z/DtXNR0eGuQe2OCwe6CXAf/HBgqvfUBQq3XqeKdaGz
	 yWwZyWtBsaSxxp29q0fKrOocq+rZDVjHzol1XJO2qfNNhVgP4E5tcrCeRKWKEVnKpiALq
	 /pj1Crd+LHcBcwLBG3NynftjOxK+6q/6XCgnNDR8lr6iTy0Tvfa3ljp/xTVdd1W+t9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
	b=FBKy4hEh1gUu8zW0xG8uMIfJ3s0OctOqoqwHKPQRRqmZVmHyli19R2XYOwnX3ULf52QM
	 qTzO1u0BYQj+0haY1QZa0fg4EsRdeftfnUsi25dXufoMUgPGGnh34+TCklcyfdpxYiwM1
	 3eLn8vr66wjRXaVekUuq1IVTtM3GQ+NtT95VFP036lIIOzxw/zZcof5IyCMRSg4vwVjx2
	 R+KYWUwNS60IkCoP5D6OYONIfOvlDOfPJgD+yoHlMHlVEssuYfglawBoVAMScQ159R6dv
	 XAkcoMt05NuaNmscKRrPl5LoZePT+EGQd8YP0/iA0ceiDEz7FhZzwuF8jmY0aEkshnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LSJj67EW;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802CD606A683
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 03:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802CD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LSJj67EW
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2978131b3a.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 19:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516524; x=1799121324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=LSJj67EWvNOSwCSJt31o99JB89blju/aTZINfcVB/sVaBqGWavIlF9XTuVpyVCOTrj
         0TA31fKxoVzAcVHdoiErcB9SGewR2N++M2vegtHdqF7nCXYWg9K5Fq/xvFXLGmCpWGBq
         sBYrhOvBedHJLI21IFOrHWB+N5Tw+hzwByPf8DWCie97op6VKmvX21Scuu/+Nyzk0ZHP
         xAoQoO/y6DLru0Pjti3Tt1A4bAR4fUwYGl1agSOI7k0scXib2ZIR0lyejKgrhgl3dr1x
         5mLILWUSkpFGcz3xFZWlfZX+QPRRHGIidBFebLH6dog9m4BTF409UXET9KqkaEkT+OJL
         CFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516524; x=1799121324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=pV7BAUxwwd1KZvh/ujGhY7J+lIXUCQH9gOInbKnZDqwN0COVkVR8CshI4D/z5o75/H
         Ek7wfPMTyMjZxgQ6Njcv7lcBrmaBJMDknTDFq7t46b8vR6STDgToHH6KhZynh6zlQcJp
         9/txorMqfqKTxs8/YmlzZK/+4zYlGL5w8jeEw35PYqNliQjpdQJhDH1SadTrK4CQWYoM
         eM91BX4QX4F/iNL80fvpD8J/jhMvndMoKCYE6JGoVrhLwD50MbJCCKBKTjITHsnTaqLP
         JZPk5R2Cs8/ng1PJLVSxuJYPd2vvn+th+56PlnkLH+UFFpubB492qt0Hf+Hj8KrMvy0W
         qwjw==
X-Forwarded-Encrypted: i=1; AL+hErGaVMjfilLNJKZCoD6BIdaEk0kmOeBnULiEoDhT5AEBQioR6lzLtE4yHqlbgFXCw1PUsS7lwUzbzh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE596ChOum+mPxdjJBfNhTVs190+8ELBCQ4SSfc9VaNAPdapM25
	lqQlVnIV9BPyYHStz6hn83bRtowXUDQsEM0SfvN6VrPvbIFtJHUQLli9WWp4qsdmdxw=
X-Gm-Gg: AZFdTZfVX5hnHs/WRIVTA9kpx7TKSRoYwX2yh1gEtWFKwnCVXoBN7e9Q9zG3yW3mZ6v
	Dtc5mKws5XcuLZP0mPz0kHguNOOs2oLBr0mR2WajB/ijjxcqCbXd9IKinULDqlFy+OyzON0dJH6
	RpTKYioVD5jfeJdQKlFwkuBLdjuYW41M4VO6YATpW8F+GYbNoUMVxiwDRphJ7GDf3pJ5wIXANwM
	bPXe7tsrm7h8u0VjBgx9BS2drgUTmJkklR5nrGMSyTSDEvyhelphZG+V5gDnKjnOUqmfL0Frs8X
	Js2Wwm8B41g5fJycQwgKTtYaCPWLD4mziMG33EtIgmk73g0HmOINO/eoJ3X6cMYyut2wX0OT7QF
	p5ppzqcb4z4rVgNSsLhCN2YZ0L5Ox6m2xWOX60TRV4Ze96QURD8sFAdDfyD2Utl70SK29K3NAXe
	QMDdqmTkJB2UV8iegGX1hY6gZbEf+5ygOzzP+/jirwoxqBZ8yBvKZ6yE+gItCds2T1hwOF7heIw
	HYoAt8iAx2t0IX5+B8jPqNPXUW0Z1Qh3f0k1WC9kUHsv5VMcycm4sbXCbTD1wF895JRZHlo8/t5
	LKKSUnYnT8M15zc9dqUgECEWKw23IfRQhUcb+8qZsURa8cAPBPfmVoKqESsmOmrMMtSmqE4bGsw
	O7NGRT4yu1Wb+Oj11IMCX0z9ZZlisShf0i+0=
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr18254651a91.60.1798516523851;
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm50649421a91.10.2026.12.28.19.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit mapping
Date: Tue, 29 Dec 2026 03:55:23 +0000
Message-ID: <20261229035523.2429806-1-william@wkennington.com>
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

In the AST2600 SCU040 Reset Control Set Register #1, the PCIe reset
output and output-enable bits are:
  - bit 21: PCIe device PERST# output enable (active-high)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) IDs in
include/dt-bindings/clock/ast2600-clock.h (21/20 and 19/18) while
clk-ast2600.c mapped reset IDs directly 1:1 to SCU040 bits. As a result,
a DT referencing ASPEED_RESET_PCIE_RC_O (19) as documented in
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml toggles
bit 19, which drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already uses as
the PCIERC1 output-enable bit, instead of the reset output bit 18.

Translate the four swapped PCIe reset IDs in clk-ast2600.c so the
existing ast2600-clock.h values remain intact as DT binding ABI,
matching clk-aspeed.c and reset-aspeed.c where reset IDs are mapped to
hardware bits in the driver. Keep the existing *_OEN macro names
unchanged for ABI compatibility even though SCU040 bits 19 and 21 are
active-high output-enable bits, and translate both pairs so no two IDs
alias the same register bit.

Tooling disclosure: Analysis, patch drafting, and changelog text were
assisted by Gemini and reviewed by the submitter.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Leave include/dt-bindings/clock/ast2600-clock.h untouched (preserving
  DT binding ABI and dropping the *_OEN -> *_OE rename) and remap the
  four PCIe reset IDs in drivers/clk/aspeed/clk-ast2600.c instead, per
  Krzysztof Kozlowski.
- Dropped Ryan Chen's Reviewed-by from v1 since the fix moved from the
  binding header to the driver.
- Added tooling disclosure per Documentation/process/generated-content.rst.
- Note for downstream trees (and stable backports): Aspeed's SDK tree
  carries a downstream header swap (commit 77459a9770ff); trees with that
  change must drop it and rebuild DTBs against mainline ast2600-clock.h
  to avoid double-swapping.
- Note on merge context: this shares one adjacent context line in
  aspeed_g6_reset_deassert() with the pending patch "[PATCH v2] clk:
  aspeed: Add dummy read after reset deassert and clock ungate" (merges
  cleanly with git am -3).

v1: https://lore.kernel.org/r/20261222205600.1-1-william@wkennington.com

Testing:
- Compiled drivers/clk/aspeed/clk-ast2600.o with W=1 KCFLAGS=-Werror on
  ARCH=x86_64 and ARCH=i386 (GCC 15.2.0) and ARCH=arm and ARCH=arm64
  (GCC 15.1.0), 0 warnings.
- The SCU040 bit 18/20 mapping itself was verified on AST2600 hardware
  with v1 (PCIe RC link up, downstream NIC traffic with 0 errors); this
  v2 driver-side remap has been build-tested only so far.

 drivers/clk/aspeed/clk-ast2600.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..218343291c738 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -377,11 +377,31 @@ static const struct clk_ops aspeed_g6_clk_gate_ops = {
 	.is_enabled = aspeed_g6_clk_is_enabled,
 };
 
+/*
+ * ast2600-clock.h swapped the PCIe reset output and output-enable IDs relative
+ * to SCU040 bits 18..21; translate them here to preserve the DT binding ABI.
+ */
+static u32 aspeed_g6_reset_bit(unsigned long id)
+{
+	switch (id) {
+	case ASPEED_RESET_PCIE_DEV_O:
+		return BIT(20);
+	case ASPEED_RESET_PCIE_DEV_OEN:
+		return BIT(21);
+	case ASPEED_RESET_PCIE_RC_O:
+		return BIT(18);
+	case ASPEED_RESET_PCIE_RC_OEN:
+		return BIT(19);
+	default:
+		return get_bit(id);
+	}
+}
+
 static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 				    unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	/* Use set to clear register */
@@ -392,7 +412,7 @@ static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
 				  unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	return regmap_write(ar->map, reg, rst);
@@ -404,7 +424,7 @@ static int aspeed_g6_reset_status(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	int ret;
 	u32 val;
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	ret = regmap_read(ar->map, reg, &val);

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

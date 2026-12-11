Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999737;
	b=va3TiL+S5B2g/0Svdr4+cucErnkoT0/pi6uwKqnyFL0IZWoWdqnABSHJofPSnrIAUAMD
	 ID6d62zbOlE8w5ad4OXZygmzRAnGfZxEkNOzOiWgMHry6NQX3AA4D6uw/zW168Ko077Ub
	 QbTl8MEZ7R4xPNg6r4ExxpWytNMYYt4+vzLd76vgbAEaNXLXObyvvC8J1+bYti4i6buQd
	 1AWJ/ponGq9QHHi2bWUkD/lqjf8URTL/bUte51ynZRJx8HOr08gf3IzWEDRJ7V2qXtpV2
	 agclzuCMllxVO0+XlvxszqeN+1RZbY0P2o20FoZwGMi1Us1xDgJTlqmenPaxjqxVeQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=PeOJ2iWrp4B0Bf4lYmK6iLFQqGvyZHNwnUpCgWVrKmM=;
	b=wD0C7JApUch+iGJTNJg4hjQ8Q0pjusQVcQFqW3OR5mePH0Q03Wi3Iad24uQHwcHxOVL1
	 vXbtCqjCbwoA3VgnuZA1x1cr/mNajgfdD12Mx8fBvGf9mB4joEigYxLojL1s+SgmnFYgH
	 r4lgAojpPzitOS284NCGg7cDgPhWY9Sw2QaJrWNQB/2hKQs5cgVjxoNFGx+adgq02kNSd
	 V5A3mJYlEv385yqR+4z4OSfSexd/ok9TJPgS9PR2tVLBi7ZEC+f7v0SX0wro7pEg0jR79
	 nQJzzUX5Log03s2EleWQReAsWFQvP/wg2cJnwL/y0UC8fLk4xmECBHFjhRrPK07ghWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miMiAycp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DAE606A334;
	Fri, 11 Dec 2026 14:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miMiAycp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E561F01563;
	Fri, 11 Dec 2026 14:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999736;
	bh=PeOJ2iWrp4B0Bf4lYmK6iLFQqGvyZHNwnUpCgWVrKmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=miMiAycpaR9ODYIYkKOZF4MYpdGcsEfRCzjKniFVmjJR0/tI8C24VuX4IGYWLIBkg
	 EXt+DYKHDz9+bKCn51/YU0OhcswIctB1SMJwu3fRmJyo9T9++wZTzhK97dP4dDm8qZ
	 K0DFc0FhVNtZr1SWTUt/fbQU6EJD1XKPwEo80w/TjS4SbP+xxZCYlofjK2jjzQ7rOn
	 +AMRhEFGVrg9FKqrWAfq5PKXKGFhYrMuudXhtT3iodPZPb2JAoyVP+7cWducNnPtYG
	 UMpdW+vn53IXa3rIBGv28Ht2DvDUv186pONf7l4BBmIEjR3uk7lhvdTcN2OrVLubq9
	 NSfUU6bBXlHVg==
Date: Fri, 11 Dec 2026 09:35:31 -0500
From: Brian Masney <masneyb@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Fabricio Akio <fabricioakio@gmail.com>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Robert Marko <robimarko@gmail.com>,
	Sushmit Singh Rathore <sushmit718@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Vladimir Zapolskiy <vz@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Akash Kumar <akash.kumar@oss.qualcomm.com>,
	Andrei-Alexandru Bleortu <me@andrei-z.com>,
	Demeter Barna <me@fromdisposition.org>, Ishu Brar <patches@brar.si>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
	Luo Jie <jie.luo@oss.qualcomm.com>,
	Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Bin Kong <0x200kb@gmail.com>,
	George Moussalem <george.moussalem@outlook.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Petr Vorel <pvorel@suse.cz>, Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Roman Linev <admin@mswin.me>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Tobias Heider <tobias.heider@canonical.com>,
	Vladyslav Tymoshchuk <tvlad744@gmail.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>
Subject: Re: [GIT PULL] Qualcomm clock updates for v7.5
Message-ID: <axwKMw6LDPeiIeCx@x1g10>
References: <20261211035816.827889-1-andersson@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211035816.827889-1-andersson@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Thu, Dec 10, 2026 at 09:58:15PM -0600, Bjorn Andersson wrote:
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-for-7.5
> 
> for you to fetch changes up to 75fb3114613c6f05b3662deccd4b34746b958e67:
> 
>   clk: qcom: apss-ipq5424: fix 'ipa' typos (2026-12-09 13:11:01 -0600)
> 
> ----------------------------------------------------------------
> Qualcomm clock updates for v7.5
> 
> Add the first clock controller support for Halliday and Seca. Extend
> shared clock controller registration to let Halliday's Global Clock
> Controller expose regulator-backed PHY reference clocks alongside its
> other clocks. Keep the shared QREF supplies on while USB needs its
> reference clock, even when UFS runtime suspends.
> 
> - Add Halliday GCC and RPMh clock support and bindings. Add Seca's
>   North-East and North-West GCCs, TCSR clock controller and RPMh clocks
>   with their bindings.
> - Add the IPQ5210 networking subsystem clock controller and bindings
>   for clocks, resets and interconnect votes. Add the UNIPHY XPCS resets
>   to GCC.
> - Add Glymur's AV1 encoder clock controller and binding, and keep its
>   GCC AHB and XO clocks on for register access. Add reset-only LPASS
>   and LPASS Audio controller support for SoundWire, with bindings.
> - Add both Nord DisplayPort receiver clock controllers and bindings.
>   Support 28-bit alpha values for their Zonda PLLs and fix Zonda's
>   integer divider rounding.
> - Add the SM8350 camera clock controller and binding, and support
>   Lucid 5LPE PLLs. Add SM8350 LPASS audio CSR resets for SoundWire,
>   with a corresponding binding update.
> - Add SM7250 graphics clock controller support and extend the Kaanapali
>   GPU driver to support Molokai (SM8845), with bindings for both.
> - Expose the Hawi LPASS VA CSR heartbeat as a clock for audio stream
>   synchronization, document its binding, and restore the rate
>   generator state on resume. Make static Hawi GPU and video clock
>   controller data const.
> - Add Nord SE GCC clocks and resets for the I2C slave and TSC, and add
>   more SDCC4 rates to its NE GCC. Expose Shikra's programmable PWM
>   XO512 source and add QCS615 GP clock rates for backlight PWM.
> - Fill in USB4 resets and keep USB4 microcontroller memory powered on
>   Glymur and SC8280XP. Use glitch-free PHY mux ops for Glymur's USB4
>   clocks so they can run from XO when the PHY is offline.
> - Retain USB power domains across suspend on SA8775P, SDM660, Shikra,
>   SM8550 and SM8750, and PCIe power domains on Eliza and SC7280 (PCIe0).
>   Preserve the Kaanapali UFS MCQ configuration across suspend by keeping
>   the UFS AXI PHY clock's memory powered. Keep PCIe PIPE memory and
>   peripheral cores on to fix endpoint access to host memory on Glymur,
>   Kaanapali, Nord and QDU1000.
> - Preserve the firmware framebuffer at clock controller probe on
>   Glymur and in the SM8250 display driver. On SDM660, enable the DSI
>   PLL parents around pixel clock rate changes, fix the display AXI
>   parent count, and let the video core clock turn off.
> - Park camera clock sources on XO when disabled on SM8450 and for
>   PLL-fed sources on X1E80100. Retain camera flops and adjust clock
>   disable waits on SM8450. Correct Nord camera rate tables, remove the
>   unused SC8280XP camera MCLK parent, and fix the MSM8960 VFE offsets.
> - Fix SDM660 GPU rate scaling by forwarding GFX3D rate requests to the
>   parent, and round QUP SPI rates down to honor device speed limits.
> - Fix MSM8996 CPU rate increases by switching away from the ACD leg
>   while raising the PLL rate. Set the MSM8996 Pro droop code and fabric
>   PLL post-divider, add its CPU clock compatible, and keep the MSM8996
>   MMAGIC MAXI clock on for video memory access.
> - Keep the MSM8998 GPU BIMC source, SNOC DVM and MMSS QM clocks on to
>   prevent resets, and correct the GPU droop detector register.
> - Keep IPQ5018 UBI0 rate requests from reprogramming shared clocks and
>   correct its UNIPHY soft reset mask. Describe IPQ8074 CMN PLL inputs
>   in the GCC binding, use them in the driver, and fix the NSS NoC rate.
>   Clean up IPQ5424 APSS typos and an unused include.
> - Correct the QCS615 CPU subsystem AHB clock's GPLL0 AUX2 parent and
>   parent the SM8450 eUSB reference clock to the board XO.
> - Move SM6375 GCC to the common probe path, consolidate the remaining
>   SM7150 GCC binding text, and document SM7225 in the SM6350 binding.
>   Correct the video clock inputs for Glymur, Nord and SM8750.
> - Align Kconfig defaults for MDM9615, MSM8917, MSM8939, SAR2130P and
>   SDX65 with in-tree support. Restrict MSM8996 GCC and MMCC and
>   SAR2130P GCC and GPUCC to arm64 outside compile testing, and drop
>   the redundant IPQ5018 GCC architecture dependency.
> 
> ----------------------------------------------------------------
> Abel Vesa (2):
>       clk: qcom: gcc-sm6375: Use common clock controller probe data
>       clk: qcom: gcc-eliza: Use retention for PCIe power domains
> 
> Akash Kumar (2):
>       clk: qcom: gcc-sa8775p: Use retention for USB power domains
>       clk: qcom: gcc-shikra: Use retention for USB power domains
> 
> Andrei-Alexandru Bleortu (2):
>       clk: qcom: gcc-ipq5018: drop CLK_SET_RATE_PARENT from ubi0_axi_clk_src
>       clk: qcom: gcc-ipq5018: drop CLK_SET_RATE_PARENT from UBI0 NoC branches
> 
> Bartosz Golaszewski (6):
>       dt-bindings: clock: qcom: document the Seca Global Clock Controller
>       clk: qcom: add the Global Clock Controller driver for Seca
>       dt-bindings: clock: qcom: document the Seca TCSR Clock Controller
>       clk: qcom: add the TCSR Clock Controller for Seca
>       dt-bindings: clock: qcom,rpmhcc: document the RPMh clock controller on Seca
>       clk: qcom: rpmh: add RPMh clocks for Seca
> 
> Bin Kong (1):
>       clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register offsets
> 
> Bjorn Andersson (2):
>       Merge branch '20261027-nords_dprx-v3-3-5d98b2c6c263@oss.qualcomm.com' into clk-for-7.5
>       Merge branch '20261104-glymur-av1ecc-v2-2-7c25a73fe811@oss.qualcomm.com' into clk-for-7.5
> 
> Demeter Barna (2):
>       dt-bindings: clock: qcom,sc8280xp-lpasscc: Add SM8350 LPASS audio CSR
>       clk: qcom: lpassaudiocc-sc7280: Add SM8350 audio CSR resets
> 
> Dmitry Baryshkov (9):
>       clk: qcom: gcc-msm8998: leave the GPU BIMC source and SNOC DVM clocks on
>       clk: qcom: gcc-msm8998: leave the MMSS QM clocks on
>       clk: qcom: gpucc-msm8998: set the droop detector bit in the right register
>       clk: qcom: clk-rcg2: forward the gfx3d rate request to the parent
>       clk: qcom: cpu-8996: move off the ACD leg while the PLL speeds up
>       clk: qcom: mmcc-msm8996: keep mmss_mmagic_maxi_clk always enabled
>       clk: qcom: cbf-msm8996: program the MSM8996 Pro post-divider
>       dt-bindings: clock: qcom,msm8996-apcc: add the MSM8996 Pro compatible
>       clk: qcom: cpu-8996: program the MSM8996 Pro droop code register
> 
> Fabricio Akio (5):
>       clk: qcom: gcc-sdm660: Keep the USB GDSC in retention
>       clk: qcom: mmcc-sdm660: set num_parents on mdss_axi_clk
>       clk: qcom: mmcc-sdm660: enable the parents of the pixel clock sources
>       clk: qcom: mmcc-sdm660: Do not keep the video core clock always on
>       clk: qcom: gcc-sdm660: Use floor ops for the QUP SPI clocks
> 
> George Moussalem (1):
>       clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
> 
> Imran Shaik (1):
>       clk: qcom: gcc-qcs615: Add additional frequencies for GP clocks
> 
> Ishu Brar (2):
>       dt-bindings: clock: qcom: Add SM7250 graphics clock controller
>       clk: qcom: Add SM7250 graphics clock controller driver
> 
> Jagadeesh Kona (4):
>       dt-bindings: clock: qcom: Add AV1E clock controller on Glymur SoC
>       clk: qcom: negcc-nord: Add frequencies for ne_gcc_sdcc4_apps_clk_src
>       clk: qcom: gcc-glymur: Mark GCC AV1E AHB and XO clocks as critical
>       clk: qcom: av1ecc-glymur: Add AV1E clock controller driver
> 
> Joonhoe Kim (1):
>       clk: qcom: gcc-kaanapali: Enable FORCE_MEM_CORE_ON for UFS AXI PHY clock
> 
> Kathiravan Thirumoorthy (2):
>       clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset entries
>       clk: qcom: apss-ipq5424: fix 'ipa' typos
> 
> Konrad Dybcio (7):
>       dt-bindings: clock: qcom,gcc-sc8280xp: Add USB4 MISC resets
>       clk: qcom: gcc-sc8280xp: Describe USB4 MISC resets
>       clk: qcom: gcc-sc8280xp: Keep USB4 uC memory powered
>       dt-bindings: clock: qcom,glymur-gcc: Add missing USB4 resets
>       clk: qcom: gcc-glymur: Add missing USB4 resets
>       clk: qcom: gcc-glymur: Set FORCE_MEM_ON for USB4 uC clocks
>       clk: qcom: gcc-glymur: Convert USB4 clocks to use phymux ops
> 
> Krzysztof Kozlowski (7):
>       dt-bindings: clock: qcom,sm6375-gcc: Merge SM7150 into SM6375 (remainder)
>       clk: qcom: apss-ipq5424: Drop unused qcom,ids.h include
>       clk: qcom: Enable MSM8917 GCC by default
>       clk: qcom: Consistently enable MSM8939, MDM9615, SAR2130P and SDX65
>       clk: qcom: Drop redundant ARM and ARM64 dependency on IPQ_GCC_5018
>       clk: qcom: Consistently handle MSM8996 and SAR2130P
>       clk: qcom: hawi: Constify known static data
> 
> Luo Jie (2):
>       dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
>       clk: qcom: Add NSS clock controller driver for IPQ5210 SoC
> 
> Marek Szyprowski (1):
>       clk: qcom: gcc-sc7280: Use retention for PCIe0 power domain
> 
> Petr Vorel (1):
>       dt-bindings: clock: qcom: Mention also SM7225
> 
> Qiang Yu (1):
>       clk: qcom: gcc: Set FORCE_MEM_CORE_ON/FORCE_PERIPH_CORE_ON for PCIe pipe clocks
> 
> Robert Marko (3):
>       dt-bindings: clocks: qcom,gcc-ipq8074: Allow CMN PLL bias clocks
>       clk: qcom: ipq-cmn-pll: Correct IPQ8074 NSS NoC rate
>       clk: qcom: gcc-ipq8074: Align CMN PLL inputs with binding
> 
> Roman Linev (1):
>       clk: qcom: dispcc-sm8250: Don't park mdp_clk_src at registration
> 
> Sarath Ganapathiraju (2):
>       dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
>       clk: qcom: Add LPASS VA CSR heartbeat pulse clock
> 
> Shawn Guo (1):
>       dt-bindings: clock: qcom,sm8450-videocc: Fix clock inputs for Glymur
> 
> Srinivas Kandagatla (4):
>       dt-bindings: clock: qcom: Add LPASS AUDIOCC reset controller for Glymur
>       dt-bindings: clock: qcom: Add LPASSCC reset controller for Glymur
>       clk: qcom: Add lpass audio clock controller driver for Glymur
>       clk: qcom: Add lpass clock controller driver for Glymur
> 
> Stanislav Aleksandrov (5):
>       dt-bindings: clock: qcom: document the Halliday RPMh Clock Controller
>       clk: qcom: rpmh: Add support for RPMh clocks on Halliday
>       dt-bindings: clock: qcom: document the Halliday Global Clock Controller
>       clk: qcom: common: Register clk_ref clocks from qcom_cc_desc
>       clk: qcom: Add support for Global clock controller on Halliday
> 
> Sushmit Singh Rathore (3):
>       clk: qcom: gcc-sm8450: Parent the eUSB3 clkref to bi_tcxo
>       clk: qcom: camcc-sm8450: Retain flops across camera GDSC collapse
>       clk: qcom: camcc-sm8450: Park the camera RCGs when they are disabled
> 
> Taniya Das (9):
>       dt-bindings: clock: qcom: document the Nord DPRX Clock Controller
>       clk: qcom: camcc-nord: Correct camera clock source tables
>       clk: qcom: clk-alpha-pll: fix Zonda L value rounding
>       clk: qcom: clk-alpha-pll: support a 28-bit ALPHA_VAL width
>       clk: qcom: dprxcc: Add Nord DPRX clock controller support
>       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
>       clk: qcom: segcc-nord: Add I2C and TSC clock support
>       dt-bindings: clock: qcom: add Shikra PWM XO512 source clock
>       clk: qcom: gcc-shikra: add PWM XO512 source clock
> 
> Tobias Heider (1):
>       clk: qcom: glymur-dispcc: Stop mdss_mdp and mdss_ahb clk_src from getting parked
> 
> Venkat Yadlapati (2):
>       dt-bindings: clock: qcom: sm8450-gpucc: Add Molokai GPU clock controller
>       clk: qcom: gpucc-kaanapali: Add support for Molokai
> 
> Vladimir Zapolskiy (6):
>       clk: qcom: camcc-sm8450: Use clk_rcg2_shared_ops for RCGs
>       clk: qcom: gcc-qcs615: Fix GPLL0 AUX2 parent of CPUSS AHB RCG
>       clk: qcom: camcc-sc8280xp: Remove unused PLL2 AUX parent of MCLK RCGs
>       dt-bindings: clock: qcom: Add SM8350 camera clock controller
>       clk: qcom: clk-alpha-pll: Add Lucid 5LPE PLL type
>       clk: qcom: Add SM8350 camera clock controller driver
> 
> Vladyslav Tymoshchuk (1):
>       clk: qcom: gcc-sm8750: Use retention for USB power domains
> 
> Wenmeng Liu (1):
>       clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL sourced RCGs
> 
> Zhongyuan Zhang (1):
>       clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during gdsc_disable()
> 
>  .../bindings/clock/qcom,gcc-ipq8074.yaml           |    6 +
>  .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |    4 +-
>  .../devicetree/bindings/clock/qcom,gpucc.yaml      |    2 +
>  .../bindings/clock/qcom,halliday-gcc.yaml          |   84 +
>  .../bindings/clock/qcom,hawi-lpass-va-csr.yaml     |   62 +
>  .../bindings/clock/qcom,ipq9574-nsscc.yaml         |   47 +-
>  .../bindings/clock/qcom,msm8996-apcc.yaml          |    7 +-
>  .../bindings/clock/qcom,nord-dprxcc.yaml           |   67 +
>  .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    2 +
>  .../bindings/clock/qcom,sc8280xp-lpasscc.yaml      |    8 +-
>  .../devicetree/bindings/clock/qcom,seca-negcc.yaml |   61 +
>  .../devicetree/bindings/clock/qcom,seca-nwgcc.yaml |   69 +
>  .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  |   64 +
>  .../devicetree/bindings/clock/qcom,sm6375-gcc.yaml |    4 +-
>  .../bindings/clock/qcom,sm8350-camcc.yaml          |   69 +
>  .../bindings/clock/qcom,sm8450-gpucc.yaml          |    1 +
>  .../bindings/clock/qcom,sm8450-videocc.yaml        |   28 +-
>  drivers/clk/qcom/Kconfig                           |  129 +-
>  drivers/clk/qcom/Makefile                          |   10 +
>  drivers/clk/qcom/apss-ipq5424.c                    |   11 +-
>  drivers/clk/qcom/av1ecc-glymur.c                   |  393 +++
>  drivers/clk/qcom/camcc-nord.c                      |   22 +-
>  drivers/clk/qcom/camcc-sc8280xp.c                  |    3 -
>  drivers/clk/qcom/camcc-sm8350.c                    | 2646 +++++++++++++++
>  drivers/clk/qcom/camcc-sm8450.c                    |  115 +-
>  drivers/clk/qcom/camcc-x1e80100.c                  |   34 +-
>  drivers/clk/qcom/clk-alpha-pll.c                   |   29 +-
>  drivers/clk/qcom/clk-alpha-pll.h                   |    4 +
>  drivers/clk/qcom/clk-cbf-8996.c                    |   10 +-
>  drivers/clk/qcom/clk-cpu-8996.c                    |   36 +-
>  drivers/clk/qcom/clk-rcg2.c                        |   21 +-
>  drivers/clk/qcom/clk-ref.c                         |   90 +-
>  drivers/clk/qcom/clk-rpmh.c                        |   23 +
>  drivers/clk/qcom/common.c                          |   68 +-
>  drivers/clk/qcom/common.h                          |    9 +
>  drivers/clk/qcom/dispcc-glymur.c                   |    4 +-
>  drivers/clk/qcom/dispcc-sm8250.c                   |    2 +-
>  drivers/clk/qcom/dprxcc0-nord.c                    |  441 +++
>  drivers/clk/qcom/dprxcc1-nord.c                    |  440 +++
>  drivers/clk/qcom/gcc-eliza.c                       |    8 +-
>  drivers/clk/qcom/gcc-glymur.c                      |  227 +-
>  drivers/clk/qcom/gcc-halliday.c                    | 3533 ++++++++++++++++++++
>  drivers/clk/qcom/gcc-ipq5018.c                     |    6 +-
>  drivers/clk/qcom/gcc-ipq5210.c                     |    3 +
>  drivers/clk/qcom/gcc-ipq8074.c                     |   16 +-
>  drivers/clk/qcom/gcc-kaanapali.c                   |    4 +
>  drivers/clk/qcom/gcc-msm8998.c                     |   69 +-
>  drivers/clk/qcom/gcc-nord.c                        |   13 +
>  drivers/clk/qcom/gcc-qcs615.c                      |    4 +-
>  drivers/clk/qcom/gcc-qdu1000.c                     |    3 +
>  drivers/clk/qcom/gcc-sa8775p.c                     |    6 +-
>  drivers/clk/qcom/gcc-sc7280.c                      |    2 +-
>  drivers/clk/qcom/gcc-sc8280xp.c                    |   27 +
>  drivers/clk/qcom/gcc-sdm660.c                      |   19 +-
>  drivers/clk/qcom/gcc-shikra.c                      |   25 +-
>  drivers/clk/qcom/gcc-sm6375.c                      |   50 +-
>  drivers/clk/qcom/gcc-sm8450.c                      |    4 +
>  drivers/clk/qcom/gcc-sm8550.c                      |    4 +-
>  drivers/clk/qcom/gcc-sm8750.c                      |    4 +-
>  drivers/clk/qcom/gpucc-hawi.c                      |    4 +-
>  drivers/clk/qcom/gpucc-kaanapali.c                 |   25 +
>  drivers/clk/qcom/gpucc-msm8998.c                   |    2 +-
>  drivers/clk/qcom/gpucc-sm7250.c                    |  379 +++
>  drivers/clk/qcom/ipq-cmn-pll.c                     |    2 +-
>  drivers/clk/qcom/lpass-va-csr.c                    |  209 ++
>  drivers/clk/qcom/lpassaudiocc-sc7280.c             |    4 +
>  drivers/clk/qcom/lpasscc-glymur.c                  |   89 +
>  drivers/clk/qcom/mmcc-msm8960.c                    |    3 +-
>  drivers/clk/qcom/mmcc-msm8996.c                    |    2 +-
>  drivers/clk/qcom/mmcc-sdm660.c                     |    8 +-
>  drivers/clk/qcom/negcc-nord.c                      |    5 +
>  drivers/clk/qcom/negcc-seca.c                      | 1458 ++++++++
>  drivers/clk/qcom/nsscc-ipq5210.c                   | 2201 ++++++++++++
>  drivers/clk/qcom/nwgcc-seca.c                      | 2138 ++++++++++++
>  drivers/clk/qcom/segcc-nord.c                      |  135 +
>  drivers/clk/qcom/tcsrcc-seca.c                     |  147 +
>  drivers/clk/qcom/videocc-hawi.c                    |    2 +-
>  include/dt-bindings/clock/qcom,gcc-sc8280xp.h      |   20 +
>  include/dt-bindings/clock/qcom,glymur-av1ecc.h     |   35 +
>  include/dt-bindings/clock/qcom,glymur-gcc.h        |   36 +
>  include/dt-bindings/clock/qcom,glymur-lpasscc.h    |   19 +
>  include/dt-bindings/clock/qcom,halliday-gcc.h      |  249 ++
>  include/dt-bindings/clock/qcom,ipq5210-nsscc.h     |  106 +
>  include/dt-bindings/clock/qcom,nord-dprxcc.h       |   27 +
>  include/dt-bindings/clock/qcom,nord-segcc.h        |    9 +
>  include/dt-bindings/clock/qcom,seca-negcc.h        |   98 +
>  include/dt-bindings/clock/qcom,seca-nwgcc.h        |  144 +
>  include/dt-bindings/clock/qcom,seca-tcsrcc.h       |   25 +
>  include/dt-bindings/clock/qcom,shikra-gcc.h        |    1 +
>  include/dt-bindings/clock/qcom,sm7250-gpucc.h      |   36 +
>  include/dt-bindings/clock/qcom,sm8350-camcc.h      |  149 +
>  include/dt-bindings/interconnect/qcom,ipq5210.h    |   18 +
>  include/dt-bindings/reset/qcom,ipq5210-nsscc.h     |   60 +
>  93 files changed, 16546 insertions(+), 451 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,halliday-gcc.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,hawi-lpass-va-csr.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-negcc.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-nwgcc.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
>  create mode 100644 Documentation/devicetree/bindings/clock/qcom,sm8350-camcc.yaml
>  create mode 100644 drivers/clk/qcom/av1ecc-glymur.c
>  create mode 100644 drivers/clk/qcom/camcc-sm8350.c
>  create mode 100644 drivers/clk/qcom/dprxcc0-nord.c
>  create mode 100644 drivers/clk/qcom/dprxcc1-nord.c
>  create mode 100644 drivers/clk/qcom/gcc-halliday.c
>  create mode 100644 drivers/clk/qcom/gpucc-sm7250.c
>  create mode 100644 drivers/clk/qcom/lpass-va-csr.c
>  create mode 100644 drivers/clk/qcom/lpasscc-glymur.c
>  create mode 100644 drivers/clk/qcom/negcc-seca.c
>  create mode 100644 drivers/clk/qcom/nsscc-ipq5210.c
>  create mode 100644 drivers/clk/qcom/nwgcc-seca.c
>  create mode 100644 drivers/clk/qcom/tcsrcc-seca.c
>  create mode 100644 include/dt-bindings/clock/qcom,glymur-av1ecc.h
>  create mode 100644 include/dt-bindings/clock/qcom,glymur-lpasscc.h
>  create mode 100644 include/dt-bindings/clock/qcom,halliday-gcc.h
>  create mode 100644 include/dt-bindings/clock/qcom,ipq5210-nsscc.h
>  create mode 100644 include/dt-bindings/clock/qcom,nord-dprxcc.h
>  create mode 100644 include/dt-bindings/clock/qcom,seca-negcc.h
>  create mode 100644 include/dt-bindings/clock/qcom,seca-nwgcc.h
>  create mode 100644 include/dt-bindings/clock/qcom,seca-tcsrcc.h
>  create mode 100644 include/dt-bindings/clock/qcom,sm7250-gpucc.h
>  create mode 100644 include/dt-bindings/clock/qcom,sm8350-camcc.h
>  create mode 100644 include/dt-bindings/interconnect/qcom,ipq5210.h
>  create mode 100644 include/dt-bindings/reset/qcom,ipq5210-nsscc.h

Merged into clk-next.

Note: I have clk-next based on 7.4-rc2 to avoid some other conflicts
because of commit 4dd10fbbeb9c ("treewide: Convert devm_kmalloc() family
to the devm_kmalloc_obj() family") that was added to rc2.

There was a conflict in drivers/clk/qcom/clk-ref.c between that treewide
commit and commit bd5d4cb7ebee ("clk: qcom: common: Register clk_ref
clocks from qcom_cc_desc"). Let me know if anyone sees any issues with
how this was resolved.

Brian

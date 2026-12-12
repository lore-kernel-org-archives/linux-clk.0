Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108359;
	b=dTipBOgqeVULpW+7CmAEfkCbO0g/4d9WKQJlAsP4FlQOt+NRqAeTF2THHcsKniHaneuM
	 VNTzCtR3DSZvCxBVN/OnwjIoyZGukfhU5GN708/aRRsYSFlLhm4qUCB20EBoY8+rFllIc
	 QfC2SUZOcntYYja8h3bJx0ApnYNtDUJCljmhjmBcJPscUfQzNjbYXTqrNZTvuJ+yD0hzs
	 XDrP79QA5OpeNdDgJgZzje7Q1CTIkMVkkssukbXjPltOEN61iKLJJiVSrEIddS8lC4Ukq
	 XFdScvgbDjVZ24jrTjgGJm73HSQR/srnVrpWg67sPw5erBCJN4ySt59cmvsp5C6EHgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108359;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4eXg63NdIyE9Ao2EcqeVGRzYLDOWx2TPUqxfan/XucE=;
	b=DeXfXoHlVqRkk9ZocIsAV/+97j2IepclhSiHNKQdD4032HbUnD+XPjdlb2SHzZ1aexvc
	 o7b1i9jNXhMLOejomBSEk8Y66/ayd2Xxmv/Tmmm3lnq5JA7H3SDHkyb3P5Z1YesRa7XEZ
	 IRhSIPsTFAHjGM513T/KXQelWk8tL7LxI+1xL8L1EeFhYv6w555IlceCoKWqb6mny9qFu
	 KtGYHdvCglWr2nyJmODSAObpkKsoSUmLF3f7P956GAn61koaCwETIOfUGVc6aJt9OCOx0
	 wwmGp5zp/VPa5Mqow6O+8gxV0dE80GUXuXoKbPV4QQ/aOamjmQcT549sT7GNZxbU9EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx4fjAlp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D8606A6A6;
	Sat, 12 Dec 2026 20:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx4fjAlp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108359;
	b=tHGlDeSJJ7r5eMkDgpsapJej92VRD4YHTiplYVA5PVe2p/sfcdBx9VqBlfV4p91LESep
	 1rJTG8mvqQnA5FF7pJ/TM1DhqSjckVHInpjtSCLo0k1PTyP2ew8bszg9Sm7Rcl53SsllY
	 EIR8rjbuwRE92vS0BfHbVF5xNHGlYsNj/QmP5fOJzhj6jSPbhCk/tFM72wRCXLwBN6osM
	 dkNPAaYRbubl93YoBX3EJNm1XgF63xIxXNe1/4t+Bz81erZSu0N9NMw7rmjgav0cMCnoe
	 OskTuHnlZfmGClP/4hOtSsiKqRJ8zyvnFJCl5WjrI2ctUKv9ZTQPXfC/bmwYpINFeDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108359;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4eXg63NdIyE9Ao2EcqeVGRzYLDOWx2TPUqxfan/XucE=;
	b=Pk77Df38+y1tbPOsjJoFWPgWFyGyyK37i/kszfxLGz3NKPs0o45Z4FUei7YPFpgJ9Xez
	 Hv9D7eZhMdK65T2EAvq/b5HvJ5RaLwEpI6nJ+2SpdaWgXM8YXncG5IDuI1TfuflD4Ayq6
	 vpebLq6KGDozjLZl0aYXLLTkz6NR3PpFJVjTlSvo4abUicWQ113xHvAT6a8OH7NKRXkqj
	 D5wLKJ2j9EzIPMpEtHVqPsbSS3b9iKzo95K0y7FEnn9HEfNqhermC611/5Oq0woigdWgs
	 05lxkvcBswBdQeuDYyeSCnERj9lCHLUTGK6S0QeirtiW5Ba4OwfjX/x4J2+o6niC3eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFAE81F0156E;
	Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108359;
	bh=4eXg63NdIyE9Ao2EcqeVGRzYLDOWx2TPUqxfan/XucE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wx4fjAlpGxfy554ZaGjezdsBo7FKM7axIPg5BVFeQ/zOG83c0OWUnvpAzABC83ob7
	 RfGwv0//j0yiPlGAMx0IdV5qKsJFnVaxKT6JEU0PNmDYx1HZhBm06lgCuIon1Lek6v
	 dWOotMKEHH2ejsmYxz+yESn3oR3hgKcGrxT2mI2pdqx7rcqSwFPR1nUVJUQJqdvtvw
	 dcGqfLzusbYzHHRvUKUbAYGZ7IUwNwt0V0XHONye0KcMxz6bXB6OtgyqE6fXj5DkOr
	 ofD5oFsnH21xJuZ7CU3WA1O7cUWdmUbkiXRCv8Ej0q6emXmgvhOyVXT21YtcU/AuDC
	 5D4K7ilSrKctA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65C50530AC;
	Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:13 +0100
Subject: [PATCH RFC/RFT v2 16/18] arm64: dts: amlogic: gxbb: add VPU clocks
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
Message-Id: <20261212-aml_pll_clock-v2-16-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1875;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=hwQu6bLeic+ZuIWt2dl48m5Rh8bbKXqeuW7W/JHSEmE=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspmoh9+yN6RZr160S2JikMzX3WKlkS3r+t2jeg0Zda
 dn3mXd0lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABNZkc3IsHVOmPyEfrenCyVZ
 MpskExLzipKP77qS8XnS6dJF5opsnQz/tJheJAnEZK04mbzzyPZsJ4cJFtVb5D9yyp/PK3W98Xw
 bEwA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the video clocks the VPU driver configures through the common
clock framework: the HDMI PLL chain, vid_pll, the VCLK/VCLK2 dividers
and the ENCI/ENCP/VDAC/HDMI-TX muxes and gates.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..ddc26a320a25 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -895,6 +895,20 @@ &uart_C {
 
 &vpu {
 	compatible = "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";
+	clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK_DIV1>,
+		 <&clkc CLKID_VCLK_DIV2>, <&clkc CLKID_VCLK_DIV4>, <&clkc CLKID_VCLK_DIV6>,
+		 <&clkc CLKID_VCLK_DIV12>, <&clkc CLKID_VCLK2_SEL>, <&clkc CLKID_VCLK2_DIV>,
+		 <&clkc CLKID_VCLK2_DIV1>, <&clkc CLKID_CTS_ENCI_SEL>, <&clkc CLKID_CTS_ENCP_SEL>,
+		 <&clkc CLKID_CTS_VDAC_SEL>, <&clkc CLKID_HDMI_TX_SEL>, <&clkc CLKID_CTS_ENCI>,
+		 <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>, <&clkc CLKID_HDMI_TX>,
+		 <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+		 <&clkc CLKID_HDMI_PLL>, <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL_SEL>,
+		 <&clkc CLKID_VID_PLL_DIV>;
+	clock-names = "vclk_sel", "vclk_div", "vclk_div1", "vclk_div2", "vclk_div4", "vclk_div6",
+		      "vclk_div12", "vclk2_sel", "vclk2_div", "vclk2_div1", "cts_enci_sel",
+		      "cts_encp_sel", "cts_vdac_sel", "hdmi_tx_sel", "cts_enci", "cts_encp",
+		      "cts_vdac", "hdmi_tx", "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+		      "hdmi_pll", "vid_pll", "vid_pll_sel", "vid_pll_div";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
 };
 

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.47.186.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701552;
	b=q2y4a2kRUPKzPVDkPxg2Al2bew0QA3zvAdlagB9ERBDVmHp1WHfmDNplcyrxsq9YvZvv
	 JTfpYgiCM922TlwvtTFMKftc9m7rbZW1cKsp3oT4lUjV5qkLzxRGpS7nCx1ZxDo1tGZ5d
	 89Yse/U/Yf7sEKvR68rfzdQ3bj3NjLpBF3ii687wZR6lQdjZXRpi2yoPpIjZO2Z1djejC
	 WxBKYK8auwjYmpygaCQOyYhmuJ4uts4JgqKO6ry9irADTf44Exj95Or6WvjpfVFzJKhJi
	 yOLyw2mFjkTEdQa9XnLWFc7wLdCSOURC9y3TmTnrW5GqTj4VM1HruPAZSEMSSSqU4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701552;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=zdMNytPL4EBQ9sYeLfADQ2m1RMWQ0+Q7JjftH0X3b8o=;
	b=xF4JnNcWGmXc3nNIu2HDCYtQzXvKkgWNGrBPMfZuNqSPWIJIWm/UeuCM8w+SN9RnLIep
	 gV/TpWOS5KGrL8XD072gQGV0nK4RCiwUfEHf0oSOf+4QLrSScpDMemI+qKYlWK1oaEMsW
	 zoZi9pHHkSx2tSzRcHeOQcGISO/RkELG8bEF99DsLCrwfQ1ARMUzinuK830gVaAG+sukW
	 MOYsRVlfgGImfykntfl/vC+OPct5MeJHfr2Veh2wuUhIypfV8oatqEll98ZT8Ku2tUByw
	 3jhTUTAUbwihlOQtWOV8gsff2TEv5xH7Xy0q0TDZ1Qnz3Doz1uBlECFLzqDn/Ht+l3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krgm.moe;
	spf=pass smtp.mailfrom=krgm.moe;
	arc=none smtp.remote-ip=103.47.186.116
Received: from krgm.moe (krgm.moe [103.47.186.116])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 008DB606A31F;
	Thu, 31 Dec 2026 07:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krgm.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krgm.moe
Received: from yuno-loong.localnet (unknown [114.242.206.180])
	by krgm.moe (Postfix) with ESMTPSA id 9E038818;
	Thu, 31 Dec 2026 12:49:00 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
To: Dra <oss@bydra.dev>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Taniya Das <taniya.das@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] clk: qcom: Add the Netrani global clock controller
Date: Thu, 31 Dec 2026 15:17:35 +0800
Message-ID: <PDcCgJmQT1ax11KuwxKjiQ@krgm.moe>
In-Reply-To: <20261231021840.36523-1-oss@bydra.dev>
References:
 <20261230-netrani-clock-v3-v4-0-d9c833c70099@krgm.moe>
 <20261230-netrani-clock-v3-v4-2-d9c833c70099@krgm.moe>
 <20261231021840.36523-1-oss@bydra.dev>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On 2026=E5=B9=B412=E6=9C=8831=E6=97=A5=E6=98=9F=E6=9C=9F=E5=9B=9B =E4=B8=AD=
=E5=9B=BD=E6=A0=87=E5=87=86=E6=97=B6=E9=97=B4 10:18:38=EF=BC=8CDra wrote=EF=
=BC=9A
> Hi SignKirigami,
>=20
> > +static struct gdsc gcc_pcie_0_gdsc =3D {
> > +	.gdscr =3D 0x7b004,
>=20
> Should this GDSC use .collapse_ctrl =3D 0x62128 and
> .collapse_mask =3D BIT(0)?
>=20
> Motorola's Parrot DT enables gcc_pcie_0_gdsc [1] with a separate
> collapse vote at 0x162128, bit 0 [2]. The GCC base is 0x100000.
> With VOTABLE alone, gdsc_update_collapse_bit() still updates
> SW_COLLAPSE at 0x7b004.
>=20
> Commit 7e77a3926529 ("clk: qcom: gcc-sm8550: use collapse-voting for
> PCIe GDSCs") addressed a similar case where firmware could leave a
> vote in place. I see gcc-sm4450.c also uses the GDSCR directly.
> Do you know which register the firmware uses on Netrani?
>=20
The Motorola Parrot DT configures gcc_pcie_0_gdsc with=20
qcom,collapse-vote =3D <&gcc_apcs_gdsc_vote_ctrl 0>, which is GCC=20
offset 0x62128 bit 0. I tested this on portov and observed that the
GDSC only powers down when both GDSCR.SW_COLLAPSE (0x7b004 bit
0) and the APCS vote (0x62128 bit 0) are set. With the APCS vote clear,
toggling SW_COLLAPSE alone does not collapse the GDSC.

I'll fold the following into the next revision:

    .collapse_ctrl =3D 0x62128,
    .collapse_mask =3D BIT(0),
> On the two register questions from Sashiko, Parrot [3] has the same
> asymmetry as v4. The SE5 dividers are at 0x2774c and 0x28744, and
> the QSPI0 halt registers at 0x27744 and 0x28748.
>=20
> Parrot also uses BRANCH_HALT for all five CLKREF_EN clocks, while
> gcc-sm4450.c uses BRANCH_HALT_DELAY at the same offsets. Have you
> observed bit 31 change on disable with v4 on portov?
>=20
I did observe bit 31 change on disable with v4 on portov:
gcc_pcie_0_clkref_en and gcc_ufs_pad_clkref_en both toggle bit 31
1 -> 0 -> 1 across enable/disable and complete without warnings.
gcc_eusb3_0_clkref_en was already enabled by the PHY and reads bit 31 as
0. I left the active UFS/USB clkrefs untouched. I'll keep BRANCH_HALT
for the CLKREF_EN clocks.
> The static frequency rows selected by all 28 clock sources that use
> tables match Parrot, as do all 27 reset mappings. I compared the
> sources with help from Claude Code and Codex.
>=20
> I haven't performed any hardware testing.
>=20
> [1] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce=
2c479de36e0fb0a4bc036cfd2780cd182/qcom/parrot.dtsi#L2693-L2699
> [2] https://github.com/MotorolaMobilityLLC/kernel-devicetree/blob/64a11ce=
2c479de36e0fb0a4bc036cfd2780cd182/qcom/diwali-gdsc.dtsi#L129-L149
> [3] https://github.com/MotorolaMobilityLLC/kernel-msm/blob/b51ed36a9427c9=
8d59eec120854b9c68611fdefe/drivers/clk/qcom/gcc-parrot.c
>=20
> Thanks,
> Dra
>=20
Best Regards,
SignKirigami



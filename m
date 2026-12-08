Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726490;
	b=kAcxnm0vDWg/gqbanrBS32NNMDNo+Q39c8v5ppKCEFl8Whesw445pzcLEUXXEEQ5nfrM
	 R2+GNWDj85Ow2Zdkw9sPGFib+Nf+FlsG91N7MH1X+QGsc5KeLkkYV/f8XJ0Z7cpkLxhOk
	 ykq3fdSuE6gUo0hxoRLgNJXLLaFWh6Zvg32HMRQVYUl8Stpm3myie3/z58opS+VX7V8ft
	 X5ZH0UT6Q4KIiRuYeLlmql03sLBUE4u61ow3OKYglPg3GEAVvGfi0J/IpJVLqVdnjysqS
	 02GxppinSqAPzGIdGuu+SGSDZkXcc4tkEIshzkSqoX6qQOc/vqe9qLh1RXeLXyT/Seg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
	b=ItxNVXrovgFrWmAoUWMR55JjeWx1eS2Si6KCbLZOObFcq6XytD7uS+eNy3YQdhFQC3of
	 q5nqdzpTU2ZLbxuHNxzXgHc+W1EhQdjsHUQlFrliZ3rTwcvjYwU+RamjcGLkquJ1dyNWp
	 zny9mFz4n6p2jzLriwnextERnauUp1QcdGhSFz/Z2JWhFhstafd1nbLOV580Z+2nSRhZS
	 DBNKrN8U2xM2ZzujW6Y0osRhlhakPYckEFF9gDhurEjDA8yM2HyhTN5I+0ba9eOUThhuC
	 T+MjdnKp02ROtE/l+H9IyywbdlY6yDiMbfyVXeR5jCofdkYbWQ+MKwkr+lA+A4qUlTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CCE606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 10:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CCE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87oseb2448658
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 10:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=; b=ZWBArLR+Xi0x6fpo
	oHhHN6BOU1t6J3x8Nado/qFUzHdq4BEkYfomiJ84bSUsU3Zeq+tfOLjpDBep0kRs
	NH3H0sNKslHujFqM78E7Glm/Lp4q0WOCFK0t5hGBZ85ZL+TNXegofmJUX8BH39Yo
	xPkbo1QlV97aAdTa79U2N2gx+fgFXebhH/xvqttu5BOLino1LQ2nkiogvOCotKNu
	DbLrJbfBXP2rYyKeYd2aXN+1iYgqDJ3Z7X2wuEh1HyyEvGBZEEtm1Kv9k87pq52S
	GNHhdHMjXrch5d5U425lyhzxZAgE2pIkS15QXZcvoRKMYGoJ5y9dnkgQDyrMUbUM
	SOubOA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68md7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 10:41:28 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so449667a12.1
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 02:41:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726488; cv=none;
        d=google.com; s=arc-20260327;
        b=nOEmVtXrS//IdS+biS8SlFSqrN5kXJA8bKDT0fyrpdzdc5TcUWGymWniQZeVl0TpXD
         5ls0EaPYjnxheuR9UOwKf128VqaTaXefYrcaFFVo7g/4Gn32+58AVd8+/IDOqcCvDaX1
         O9zdsHqEwuSLLXrdA+gkAlbGAEIVGjjDnDsc+0C0VQrec9RCITP+Hme0eL7TvsGIsKg5
         Z2Y/u8azGi8q6TrbavwBjBmRh/LQq/anO86SzOKVpJ54oVR/pI8Q0Xuledai5jYWqzTZ
         +vL2K5pvk8Xea/nY+/yz4Q7/P8/z42F/7Fert1GDZEybqAS+d0v45KYUbfPPb3jPQZWi
         C6AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        fh=CiqTpReiDDhgD+dq2YiUBY8L80h7VXPeIL7a6LsykXE=;
        b=HqPE8vpUL2++dWnjTbAi4rBmwFnE+DGWhWKpjpw9OABOCWsuVOey2q0QSh5GfrAYwV
         7Uh5pus7xuYyLBvhyB2YTc+NEiJ1s7j2IR45D1f6JU4ads32QpH3DHG+xSYer17gzAjM
         jjoky1xAEhqenrojMhLPYV6hI16tiPiZpIaczC0eHFH/sGp0bAI1WzfT8vHJjS9bGkdB
         MszODWunACy8akYdoM9+ErxvlW5L1bxvqcPQVV2HrG6C5sPOze2dGoCWZNJZm8nxcpiM
         rrm1vM/MNrYA/kKc9Jt6cvbpQLS5I7ke/FQB4lTmRdShzi772moloNFDT6b093F0ir6A
         /Stw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726488; x=1797331288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=WoDaPcZRYKfxcs9z06RSUJS+JWRg5L97YidevtUcfsA3TVAXOF9Q0kQZOIFevfqxZE
         nNazOCpBizUH7Kwc9uWX3ID2pSmAq+ShfaEqjfH8zcwxWz95vjgLQyY/KJg1c5RRgmoH
         g1UYWwHPXrgxo8Zqi6x80v25xbNKAM9qtJ/UlKfVpVL+9cVj402g6n/yQxo1+GUO138X
         9FrVCkkIcmWps4vrA+p4qG/J61x8uh9nIUweOlzf0DgCc6JIm6dXcHU7tiuIb6O4anvW
         8VnmZgRHJ6WMPyaVqRI+Gjha6dgknCOc2oIe2flAUIRCAbBkCwXJGaDrF24AiuB0VOiv
         SCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726488; x=1797331288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=N0ZbJcyRjRubVUa2IdKSYKVsmuo/f5g54ROhon8fcNUAl8TqEgW1qSdtOHNZ1SXuw7
         BrcOX5o9n4X9Z9FFuE7Ob7Kbli0Gk6AKoT6miwoykxZiaTGyP8ylEZywen3p4BC1FEZf
         6VLBg2Un1OBSzZJg4/GQe0LBDtnRTHYdbwc/kdNEwnW4hiqRsUnQFQ7eGgk3PkMD1sYI
         hje0+zkKZx59E7xAHVfiJK056LEwGqHaYMlZ9PJ1RxIjvklaeSvg3W2cWybfMcELq3VO
         q6d+T8Hn+PxZQE55PpAJxyhdYWtPqMflfgbY8VfL0e27kiFEQFd1F+mXhTT/NXBKTIFq
         ZdEw==
X-Forwarded-Encrypted: i=1; AL+hErFbvGlgtW65P5pfMH/Iu3D2HAhqnVvZAsXJi3pdScyXVMbG/ZuOubAkNznLkI3YhQnNSxVL0Gsi7NM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1sS2ckaqm7Vi2AleTGfJoPA2zTY2Bop1tTSpr9DrtCuzLt0GC
	/fPaIM88FamhA2AnEJ8UhRxrCknsVXranb9QFuMAy3YCLhvvHb/M2FULm9hIAyDqfmNW5Fg3nNc
	1Q94zf3KSm6A983/k0UkhzSKe5gx7kRYLkekCWlh0rcTAa06CU7o8KDRkMxPnCptMf3kJmRnz8z
	RV24qxqW6WXFmy0+yz/KHuZvr31jtBi+SCuW/gQA==
X-Gm-Gg: AZFdTZe9a5A7tS/+uc+VSMCM0nTdYlcfy/4QEbgSyJ8u/7LpE3STquieJ8lI/g4dWld
	fhOj1yyDP4oGaFzm/YfYi89RpP2MbEtVAkXoKnMedbYS4EemiVS8xyZzNjzkE/AyGw04stEQwbf
	+sb8I3q0q2i/B3KmUvWftpv/EAPvpx0pTvQiQ08oKt1FlfoDwP8hoZwzyIwA==
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f3fe845500mr16140775ad.37.1796726488141;
        Tue, 08 Dec 2026 02:41:28 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id
 d9443c01a7336-2f3fe845500mr16140535ad.37.1796726487655; Tue, 08 Dec 2026
 02:41:27 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:15 +0100
X-Gm-Features: Aa3M54po2wWQmUc1KaE6FrbKxRelc_z_dqebU4nmyMk7ilGeoCpnZppYCGhSL18
Message-ID: <CAPx+jO8+JCNQ4fMqvGjrL6Gek8HgnUVA-Yz6JkBXBMhP1qzWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: pWGIMZamwIk9CpgYeK8q7zVbxLMB4p3J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX9lufOUvmBDB0
 piVUWQNB5ihB3VSuaECloJESdghHH/aemmaDSWT7v1XYHRE7NaxXqy1yxffURcNlAFhdrIO6j1r
 I+obdIoSWt99wEH7+zCAOz6PwlRA5V4=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17ded8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=YItbXUUC7HZeSR3BX0gA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX0IKT8dcJcahG
 WpzNycBQtT3WdoWl78qhZqg+VPWNOZmUYXWfXscyZ+hTqzwePEVa+S/rn4T6cn0DwpFD8PHbkcx
 ihc859cVKQrhaUQWP/wRhb7gdUqhde3y2IltTZwRmtO73vMP+w2I1rtyIcFVpALUFtzs1zBeaEk
 2Gv6e2etDdfdpuvRqkiwPltnQz46/UGK5ygkXLF7Sh1lBxZGV3LR8BefNOp5y3b8/2039LGYNYz
 gFcE6O731PUEON0kQ1pC9Ex6H6jSO3MERSMO9hWJCsVSHCREbVNrL3B/t3qQAcBQTE1y7O5TYmn
 wAlM2vqV1qEa2Chaf4A8tC6WDHGsUpMQXUoQAptsd6jRCry/q8AzS5lZj0KoUV6oqpPuzOGg6Np
 j/NrOZdXFO2DlRqBS/Dv3txQ8RW5oGKNveWXsmLmOGDP4SY33erPejch2qNAbj4WmymFMXewT9E
 HQbz5Wg4pk8i5FyB+iQ==
X-Proofpoint-GUID: pWGIMZamwIk9CpgYeK8q7zVbxLMB4p3J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/clk/qcom/negcc-nord.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.=
c
> index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1=
f364135ffe1b3bf 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb20_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_sec_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_sec_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>
> --
> 2.56.1
>

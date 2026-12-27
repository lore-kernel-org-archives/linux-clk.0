Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361205;
	b=fq+4UGSngbpOd6L2bXKcOwW9SafnjzOjGWDSdqolEEIug5qMwatG8Ns8zUEh74TmG/tC
	 HQB+4x0+gxgOdrrmVqghAfjRMGQQ1TtP+G/9ThGYgBt+Ol1o+U4f0od7Z93QiWCJwF9PT
	 t+0tydNDNkQAlNwes5MiYoWvCQCia1+MuCyuztG5/m3lgN2gMWVvqbARn6aMGxn2GXJoP
	 zeNM4JWgt9bGnrz9QEEgZoBZhMVp634EGE6b6Qf2l4XHr+lwWo9ps7q+A6Xmcp3r+EIsB
	 EBRLbpjjUoMjnJrlDveVL01cE7o/okHUGI+80/jUl0q0WajNoi5olgAsftB2TkryaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
	b=qFySjJjGfDI3krPiIfHqUQOAQb5lTEwvDFOiXVylTl/0ZdWpZItrf7AfOA22rPYfDDPQ
	 YfdlKUbZ1jNICab+wDeVCZnZPeUWluy3NCmvPECsWb+Ue6qwqjhqI0yCVMXAq10XPy/EV
	 K0pHRb8iBo3YhUi1jYHbqjgUL2AIKqDQwaCqE5n2qb5wSG3LI4fQeb6Z5UCVMGucEGml+
	 1TcMuPssjY1jzbe46i7DrGDpJus2Dw9jHUxcRENm5NgbU6u7H+0J4PMP/jlnltNg1eTVI
	 SII86iJVc0gFp1nOTbksajRawjY73PIfolUQuK01oYCL2WWucm0hLaFH4TvSDVfietQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnoJEwyg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvARGqZu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00070606A31A
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00070606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnoJEwyg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvARGqZu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vUZH572643
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Frgc5623AWz/9D5BXDM39K
	kDzUDoaGAdSOnvbJegl80=; b=pnoJEwyg+AkuhpEPe7QZ+0/qLu/eneGhLNuQOe
	e3xH1a6fRyielqbLChPkbpe7w2ywAmztPKxBftIVM5CTrp5JKzbxJ/TVPM9NPYNL
	qJsxcZPd7F6s4Hh/T7QK4cXjWZSbzYCNguxufpO3BgQqPw8IBzLnhe8ZlE631KaB
	a4H/wSNKbNbC4OG/WIvtXWc7MF4oVwT1hhhCQeXwTcddl2lZX++QZdyd7yDg5hXk
	aGUr3ANv4QvMdASEhoJrNkd6cSlV+yNcSJS2NMVcychdaW0PljaxIvZz8D9UK/Rp
	x4LPPklf0QQARijeh3ooLd5HC+ahk9PQ2Jg3CrqSK2Q1slBg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a8tp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 08:46:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso1063548685a.1
        for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 00:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361203; x=1798966003; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
        b=TvARGqZuSXsothq5EQYIy4Qi4CymMWnD/aBT23qqluE0YKvRxOLlhMX1r3F23k/lgM
         rPzODG3teO+btdvHMJ/BjMfxPFfZO/z8Hb8YX6CL2z8VpJ8vRny0nTYK255+Wv7TcxTC
         +vsJ3R+S/+ru10bGJH+MYn8zk4G7snWhAuvccgIrziN2/rkULSCkqDNYrJcwF0VJILD8
         5MlRYeUnSzgBhKM+bADUtK6cQPBamHK+QN4YjD99G3lSsWtmqjIf2rVCmhYCi9vs3p/G
         DeVzSGEf0VN/G9YFAke+4g1TI1XC9PN0b7BqARoo/LCLCU5n4Kq8VQyomHI1VORbPvfF
         sYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361203; x=1798966003;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
        b=gR5tCAv8fdPj2PP3DOdYekjyswN7nUOU+4720YBx8uLNlYGwmFqkscqlCjMyrzqYWR
         gCeA+UbY/o+dVF9T+UlWWiXU4ehj73CnJSaI6jguLKX8L1ybnum5M3ufhOdWQ/ThFRIh
         debsfMzqtSa0SANfesKYHubEPF68d3vKN6ioi+6vY6KRWSR+u+KrUfh6k6s0tVRX2Eu5
         EkP39BwQLbO8X/U4wMPAnnwZYPdo0lq39fNavFgHAOp+0bnycvB7BODz0c3wX7VqRsIE
         JNvnaz6DdgP2paG3mVwLYcl6n2OBdUkyrF2HXU4wATOPlB0PlowmePZU1nvwJlgcePRe
         fT5w==
X-Forwarded-Encrypted: i=1; AL+hErHnhGdzLiT7ANRpfS/blZ64wsWDopgdhpdDxE7FCScw2cLyP3TwRTNIFik2ynywXaPbuu/Xgpvul7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1x4J1Zd5+yQN5r38yW9zNx4oxMe+mX9UL5hB0HqpxHaJZydAd
	0ybSg8XqfP323swAwzq3qSPw+mxh1bpoHl9V4062UHtytTga2ixdlk6JC0MrTJaksxKOs8u//88
	aAi2qHij2RV6noQdmm579wojRBSNB9sCZrJ+wR/qpTlp8/oWE1KG+nrHFdGipzsI=
X-Gm-Gg: AZFdTZdwLZklBupS1fNYowF+tMyB/p7kZEaFfWKURWsvIn6A/vOno70d+SD40VY4YuB
	W9eA379iL9pA6DOJF4BIAc6xRHfFmuYZQYV0KxQpci9XLXHbycozjztefofhmR02ylRasawXvgX
	eT9CVGWLQr/7/DoZ2UCAtE5Hgpft6ht0+73iI5LrhTz988c9o3IA+x+9SuRcXbk+wxYpaLZK55z
	QEy2SXzsyfBDueCY7TE4EVlxUIsEJKFhcku1gwSmeIO7NqEiyAbDba2wmQqt3vjIdZ1I+NAbM1P
	nRD20xrNGeXqoazWeU5kj4Yx0ipbw0lG6NDd+YyC3pP+5U7TWd8sOMTA4mB+z+AeN7gJWUskFPx
	uO6uRMid4cD0XadGBvMwTv1NykoMGuToMuxCdqjT90zq1bV4YF++cHJmZzKvNn4Y7UWdSxGH5ja
	AAi3QPbiKkHO3CWGfcZvDW3g4tKLj/hYTMeSi51MmtDN71nb+rYkDIPsX5P6D8YyPemaE3Ku5i
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr2045031885a.46.1798361202812;
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr2045030685a.46.1798361202343;
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/5] remoteproc: qcom: Feed the SDM845 SLPI IMU its CLKIN
 clock
Date: Sun, 27 Dec 2026 10:42:30 +0200
Message-Id: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHbPMGsC/y2N227CMBAFfyXyM5bi9foSfqXiwbteg1sCNE6qS
 oh/ryk8jjRnzl01Wao0tR/uapGf2ur10sHsBsWndDmKrrmzghG8AQi65Tmi03XeNJ+/tE8Uhcw
 UQEbVR7dFSv39D34cXtw2+hRen5W3scj31p/Wl6ZuaeVT/9kPwQTnMcYxTEzFJvQCKRAAGhyzk
 LdSzITTs0OpiebrPNe1DxGIHRXDBjJyij6LzegKW4shRGMt5OxQHR6PPwc5l8z0AAAA
X-Change-ID: 20261227-sdm845-imu-clk-6ab8eb1972e0
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vUs5VB5KOfR8w03M+ATvphK31DGlLKq3aeMgVXUck34=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBnM/pd4VCTf3GS/4sx9jWDkb/zF3wrZm34I
 18v5NSeB76JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQZwAKCRCLPIo+Aiko
 1czFCACF7uCjbPTZXX/nUqPlEiL87HpRpw6ddyhhr7N32kjQTKm0C8J9FIOpoj0tJEOyRclgDA7
 p9HGBq3bZfoPu1QOoV6svosdlbLSGNy20i5RvoApI9SBqG4tuTVzEaRj6qYWn4qhYyA4ZM+av2p
 oCqi/jlZZmC8FN+IL6x9Inqev9TQH5nFyAW9fB4Y6mh7vSQFvFvudIeBZ02PAlpAaLPVqI0yKQ+
 oo+uTp9a3xGgOqKKElA0wia5gEXU5fKUxS0r4MxXY2qFJaDPWi3B20+0D34ZMGOqihqyMaqHmjO
 QsZxP1YlZIK++mhvR+Z15LWikIOic65bMXcnqpJyM37uP70F
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: vYdF4XxaWmYuLdDvn9Yf1whahnA_z69e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX06rDqmbuHZhk
 IUQdtO9iX92yMXMOeOS/2H1cQbj7DQkTwxASR/HyrfURbI5AsbFuJAf6or9PKuZC2TlS9FZSh82
 cjWBtq4wBWJr5Bp+cJDF+4Kvis0T4Z0=
X-Proofpoint-GUID: vYdF4XxaWmYuLdDvn9Yf1whahnA_z69e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXypaLXeeNvIS+
 RM2ZSLMn5WG9hC/Xvp+ArcmXSHN8mnsgyEFzZBQ2C+S+YRMPI5sbCaDEgIVE1eUTjRFQtcLYN7H
 Ma0XXR8k2tTvy5qLEWy7F2c7FE/+Neoljgkvf1cSbgXjKodmvMuZhYcU3yDaAYssNyB4jJWUQR7
 9ZoMNVAmm+xMofdRj2hNnwPM/6M3A/TKY5wDCOKOFiK2J9MFnsv/BGzZSwoTAa/QIsHDR2nN+zZ
 wiX7W28beVwZHhEYAKQVJp5/rXt3kqjXcrlHoiWnsJvDj69yGwdG6pwriLYrDemQ64aVXO5L13D
 IOxuKQRIsFhszKnP8P9rIXTS67YqcZ9PVJtg4Z+SGy7/tnAQdkRLGRw1FO4l+hSV/QPwfm2K4nw
 CNVXqDnRDS97hN1nSc4m5gJ2qRy6Ru1/kLP7xrYSLNQpw/d1nhSCCInWz7YYsrecfuBXbVDd383
 cqPhjsz59DptAq0i+Yg==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b30d073 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=W6ECqNH7cMBAUVYJp3cA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270034

On RB3 the SLPI firmware always programs the onboard ICM-42688 IMU to
run from its CLKIN pin. Without a clock there the IMU initialises but
never produces samples, and the firmware can't enable any GCC general
purpose clock itself, so the clock has to come from the application
processor.

Let the PAS driver keep a clock described in an imu subnode of the SLPI
running while the SLPI runs, routing it out through the pin states of
that subnode, and use it on RB3 to feed the 32 kHz sleep clock from
gcc_gp1 to GPIO78.

The IMU pin carrying CLKIN is shared with INT2, and switch 6 of the
board DIP switch (IMU_EXT_CLK_TOGGLE) connects it either to GPIO118 (the
default) or to GPIO78. The IMU only produces samples with the switch set
to GPIO78. With the navigation mezzanine the onboard IMU is disabled
through switch 5 (ONBOARD_SENSORS_DISCONNECT); the IMU on the mezzanine
is handled by the Linux driver and doesn't need the clock.

Enabling gcc_gp1 from the sleep clock takes up to ~210 us, longer than
the 200 us branch timeout, hence patch 1. Xilin's series [1] also
reworks this timeout, scaling it to 3 cycles of the branch clock, but
for gcc_gp1 that keeps the 200 us floor while the enable takes about 7
cycles.

The series depends on Xilin's clk_rcg2_calc_mnd() fix [1], without which
gcc_gp1 can't be set to 32764 Hz. Sensors on RB3 also need the SLPI
fastrpc fix [2] at runtime.

[1] https://lore.kernel.org/r/20260406-clk-qcom-gpclk-fixes-v1-0-7a14fe64552d@radxa.com
[2] https://lore.kernel.org/r/20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (5):
      clk: qcom: branch: Increase the halt check timeout
      dt-bindings: remoteproc: qcom,adsp: Describe the SDM845 SLPI IMU clock
      remoteproc: qcom_q6v5_pas: Enable the SLPI IMU clock
      arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN from GP1
      arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: Describe the IMU

 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |  26 ++++
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   |  33 +++++
 arch/arm64/boot/dts/qcom/sdm845-db845c.dts         |  27 ++++
 drivers/clk/qcom/clk-branch.c                      |   2 +-
 drivers/remoteproc/qcom_q6v5_pas.c                 | 156 ++++++++++++++++++++-
 5 files changed, 242 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-sdm845-imu-clk-6ab8eb1972e0
prerequisite-patch-id: 71756488079cbf3a46e2a7b224140deb63ef1949

Best regards,
--  
With best wishes
Dmitry


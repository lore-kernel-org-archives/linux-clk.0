Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985168;
	b=K/yJDo6uRXjbSvXrhvKfKy8md4x/WcAGTZAMiYTGDgWfykDUxsw86PBCFH7UgjqZSy4+
	 CegB2VxbI7W+3DQyqAL7cWF62CKnHWW+CgVNYZh0Vy19ka7Cq7/6/osvxJWXYBlZYOhJJ
	 g8lx/g/SBWA/3x/+Zii3v/Pw1px7d9JCTJhyN8jnunr6YNWv37qo4eZ0nHa50CPiHbfD2
	 s5c8qmgb2mWGjIdJehZuKv+dDjs8ilEPcrpsMgjTr0H5TsN+seaem8Os/xXx8eYV3seGV
	 1QoXaqGbZgKmwMycPCHJcuKIaLSM/gyzAc6Ofwvff4ePHbwzSMORavhY+So8YmuKm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
	b=MozpEqeE4BQ5NoNQmWvsGAGk+u85HljRvJqjQFquWQgdmOZ0fC+ZzBgJry3xe/IY709h
	 s9bjigakf0Ye3R9g8qzPOJufTuz/Xp2bOIDaF/XpucJGdhTiKgPA96Pq3ypAoPtOV50fT
	 k/oX6RKV4SP6iaayNEWnOnzFTCowKfal4ZLL5Z7cY2dA4GdZo+Sb/7weT4rxW6BWajzhO
	 Mq8LSys0ESW8dM1IjfFhNJDgEIOdGaMeTCncPDj9TCUM2/ITUhpS/8Fhx3OdxkiyVYJIG
	 3PkIbe6WQiFd3qh3E0O7dq2GXgCaaWsyswYsua08Tgq3LnoyanU71gDOKW5Z0C/7chw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlhAP2Mp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C0A606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpljrx3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlhAP2Mp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pH1x1474265
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTO
	qAaRnjWs=; b=cpljrx3vJ5PyWd1y/nlZ7YYlGRVmHyjEvOYtqe1pju92CRSuJwE
	9s9LEiqk4fjxIaCMUU9h0r0CXxdAHvaF+e3RxJfvXIuis+6YNvDMm7g2mTdRlBWM
	bn4hmHCLBq5UsuQH8skvwjTUxrTXrxPDrO3KX6shS5K9p1a1v0R28JP1p87QjF5v
	hTdmDSE6GM6F4p4E8zmxmQ4qPi9NzwmQV75zdaUcS02DBkpqpQQv2uCgspDkNv8n
	JX5u7T0xzUZeqfYe8VjuSPBzOpRP3G0jpOK6ycXkTru7202DwdrLJERH2PGsCEUe
	LdhMCbE+AwgljVBvpNobfjvUgaLuWBpcuGw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0vud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:32:47 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so18611296d6.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 02:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985166; x=1797589966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=YlhAP2Mp53i3Jqj1oMGN8JFvGVFTEF6jrGx9l/bawew01VBcnabFKEeoEdn30Vhxz8
         kCinHOMFvgUiKkk9qDvYeGoXLBp7aahAX4gKeE/a1UjIvZNphJRKre5Kv/g1C/NsFH+m
         2ok/gdssq6ZK/pUrSLurQgAGzQldfAvoiuDEJAvoTcHV1KnoPTSXB+Yd1ieuLsAnqsjR
         VYt5exEk93HbY+zvjtNornPxwsSPotE5QDjh4gQ2Pu74dampBrqKt9rBg3PIPXWL/7RN
         7aDgN7Ot4VojosS3TvyMAeQEiUop06FQU6MRTMFJFLI0+MuNFq2iq6trO49xZs7GoMjT
         JA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985166; x=1797589966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWudXOwzrX832H4e4cGmOVqxM5ULkEysiTOqAaRnjWs=;
        b=bCf4fnqh7KY1pimtWzsav0BYIfRzEIVihDcslKMKKr/merW50HAi2wg7Wz0BloNoAl
         4lEDOvpfDUKqGlEuadTXgwAz5hB6H31pCcRlj5KhkHRDKoJQnc0lNpKcfLDkbin3NsWy
         ANVKGAaTgXkQtolkMtfwB0V1N+/IUZ5o3XBt5H7Y7iqNnwALpyY2DP112eter7gLa8yI
         Q4BZnG78xWZOowrMNXEBObQvcVnsTXBx+0vIKRJXri0uPS3qIfzt98T2wsNAS/BILUs6
         H2uWDRW6+Vs401tJgRAZV8/1duTpKBM2/4roqKcksC+29vAyb6aE9BoF+X+QKQazGdOX
         x//g==
X-Forwarded-Encrypted: i=1; AL+hErGggWhNoaTSpjCV+9Sx2dM3RgNx0HkBkHWX3ipOAlrcNP32MwB6bjIc6T/7Uc7h+1t3TGMvn7GhPGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GUVCRFWL78yY0TU5Vc2XTAnfcufijo0/fbIc3dkM7nOlk7bLp
	YlevOukQ6zS6quTqtGhnIXI0CUrb4Sr8ef2PF7/d6Aqt4JaRR82ed7yvf/drDhik+Yie80ha1Zp
	UgpKeKo9pNMCHIBGDqWK2Qu7XBfMjReTRBSQiPnBsB1pIQY3I40EfXpXP4Gi256E=
X-Gm-Gg: AZFdTZdXzWWrvGC4IyCejNfJCl39GbHERp1ZV9iW0bJVbasG0xTYjIHEUHrP9PqTcfl
	U0X0eMJPc/Ur5VLKSjdna0ovDmKH3IKs/0LZ6nHb5D18qQ1JqpJwyMUhKhhrmLAn8KWI3e0rffr
	rt358DZjqthzLhVz4/t5ET0VLswdez+buKzAKN3G2hh4PhqEu+g2m3Gpg6lNFs1ArBN4NV502as
	KTGkRSiZ94n7PLun3XuG7U4nsbvFwjKSp3fS+KGRrIvDditPFMMN7fGeC12gdd4ViTx0qj49moR
	TbgYY24cM+LqCd82ExhT2Bk6NKW1xelGmxLx0tBEhMQNg6AJxkvEtDLzADX6VRnade30EmJVCxO
	53W/rjcm6QaGYgGSwQ8ZL+uj8mf8XfhzPGb1LRJ/FutMWwEqfbUak2Hxm8cy8fVOpVH9AK+42qQ
	ps9nrA/olbog==
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296841cf.58.1796985165994;
        Fri, 11 Dec 2026 02:32:45 -0800 (PST)
X-Received: by 2002:ac8:598f:0:b0:55e:29cf:65b8 with SMTP id d75a77b69052e-55e99144fcfmr39296441cf.58.1796985165300;
        Fri, 11 Dec 2026 02:32:45 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4312275f8f.35.2026.12.11.02.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:32:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: imx@lists.linux.dev, NXP Linux Team <linux-imx@nxp.com>,
        linux-clk@vger.kernel.org,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] clk: imx: Updates for v7.5
Date: Fri, 11 Dec 2026 12:32:38 +0200
Message-ID: <20261211103238.1888385-1-abel.vesa@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXz4eZkHXFh0H0
 QGVEGlSZKtYgZ6NQjL9ly9NgzwTCdeyYtGpOo12WZVRtSqjiOXbdW2wyDwwnQWBGjUMlqamwwLi
 ZZhd/EhrQ70qkELer5qs7CoSi+sSAkI=
X-Proofpoint-ORIG-GUID: vGP8dSvvqjeTcL_lP2ZDnkmtzDRTi_vI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX2T0pU4stVFRM
 BRXtsl1wrSvMRaN7BRc2b2jZl5QBnpvd+PSWbG11rKA66ULTgWwRomHQcdJ7YiVo1i6RgE2svfT
 iPrWw6euml+sI2cDQJSttJ8SVZaAFBWrVFi6U9ZcC2YXPGnC8bfkJmFed3BA2CB7Q4yy9GOMJ7q
 yxuRVSQ7slCtYPHJ8O4ukUa1X/Bo/KZcij5cDeP0zfQnnN0y+wzPn6+te1voAJ5xg/JRD0W4beg
 humWbQ42KvGN4DrEkcMMc2Ll2AQ2J0mspLV3sb1ZVwq3oGycIagA0za8ufPszZ8nimIlaoZSgC9
 jGZ+95KpvpTWTvruH4unWq64+csx2czsCpnnPu82Zv+W8iDBCYVHvMs2sz9h+NQT29UfIf3Dhwb
 sbnoKL+7QMCkxc7pBuHg0cr/iI/To/65a+l2j8lgWpp7aTLBOab9DbFjd+xx5EPHrWcI9/bDZ+G
 jbrLkeTG2BKPKdI5UmA==
X-Proofpoint-GUID: vGP8dSvvqjeTcL_lP2ZDnkmtzDRTi_vI
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd14f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=Cb2_Q8YfTQsDjjc_npEA:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/abelvesa/linux.git/ tags/clk-imx-7.5

for you to fetch changes up to ef22a96a4d7de7d67e91a766f1b47b40f25b1f57:

  clk: imx: imx8ulp: select REGMAP_MMIO (2026-12-05 23:58:51 +0200)

----------------------------------------------------------------
i.MX clock changes for 7.5

- Harden the i.MX8QXP LPCG clock-indices parsing: reject duplicate
  indices, prevent a stack overflow when too many indices are given,
  and return an error if the parent names cannot be read.
- Fix a potential integer overflow in the PLL14xx rate calculation.
- Select REGMAP_MMIO for the i.MX8ULP clock driver.

----------------------------------------------------------------
Abel Vesa (3):
      clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read

Florin Pavelescu (1):
      clk: imx: pll14xx: Fix potential integer overflow

Pengpeng Hou (1):
      clk: imx: imx8ulp: select REGMAP_MMIO

 drivers/clk/imx/Kconfig            |  1 +
 drivers/clk/imx/clk-imx8qxp-lpcg.c | 20 +++++++++++++++++++-
 drivers/clk/imx/clk-pll14xx.c      |  2 +-
 3 files changed, 21 insertions(+), 2 deletions(-)

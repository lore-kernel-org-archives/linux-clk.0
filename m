Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411256;
	b=Y3xED1T6P6rFaIzDBN7YscHvYH4HNGki5JJNdRZ20DW/y8oZv6AjSS5eFfHYz+J6AneE
	 0c9LYe2fH4WyVXxHIKrbw5RPl/fBhJBJUhn9p/WEJvSujjPoGCfMoSo8OH3aBS2KVvZbI
	 OhnTPKx0Koa/FI3VQAAyMfcgRn2lGOZWqxedNCQxk13C0PXZ62oe6lJTfjMm7GU+dFrB9
	 GWGnUZ28urLcHSIL0fCfyt8RClucNwml6bxzVBtJ5Hotd0WYh4n6v0e9puKGD19PV87KQ
	 FaEGmBMdyAYfg2K2pmkwpMkRm0cqveDufVWKh6Y34kzSDiUXhc3IfERLZTgkzhKLm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
	b=R7cLFubn57C7JopN4ALAqbumoxNBjQ6kdkt7sDfgzOUOwDXONK6dLil2czaytr20PeLi
	 jdjQtlLKI7zFag7gRdHhZ8CCA7vXcBVh/a0wNdHoDFOCEmyIjnPx7xAcn2Np9AHyW+e3Y
	 NVIDmFAE3PQPzT5F/6fBZG1i+1f0oDJYC/5luAdgAdEshGpu9+z2ya+fiowsJZdzlvvtL
	 Q2R/wKnJ7m7Mdi71fyF0NIX858R9PISjh/kW6YNOV0OsDMSBCd/nzAAzlLRA1t0RjVY75
	 VzHkmppU/FCPFltao3PY7vlJeuQJcRiyk/zm3TTM7U3laP3lCvqn0rWVmkLsmIsLEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dv4uZloE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsPG1ag;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC212606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 19:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC212606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dv4uZloE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEsPG1ag
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6a8j1716916
	for <linux-clk@vger.kernel.org>; Fri, 4 Dec 2026 19:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RXKtU/j3nEcAaPp9uLExzO
	YeZ1U0xQjVPm6HwKIEgek=; b=dv4uZloEahAn0VZuPBfeHrn89zYDalS1fzG1QB
	orII9dip9Fkn/9bMM//6Knsdy4ka1ofdA/deCqi+YhhGe80tfAOFK3TBHUbZbMH8
	e/Gg6JFP8TSwuS/9LJQaEcGDlSRgfSnBDiOeMHBPr/5wxgJAXGRG6wIllCTjx5J4
	Z0dIKYdh+SpHK5qyVmDLG7NWOoNf8/A+8GCoDIhghcc56x/ckQvieyBIwWV0wcmB
	CpiU201O9ipqDIKgbMOv+VLp76xrsMOOEkwssfDxUCoNk8AsZITHYav9YLv+9Yy7
	VO1KZ/lUirAHlyUyOMdoYtuyFCyQ2E7dOFQvlW/soOUoVBog==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ptms9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 19:07:34 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so1110478b3a.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 11:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796411254; x=1797016054; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
        b=dEsPG1ag7B3VGo4m+iUEMRGP2JBavpxVtXgeByeiDKhvmzuHNu6NvxuTKspBdB9StR
         uTjUKlkeb5BskSu3NHh6JsSiweYFyvqu3Koh/6b85Hloh6eQCmyBo7K09cAZzKPnfj7t
         mj+lafDIqo251ZqwFenMCKorVbUbNPjvsaIbGsJlY3QEO++8ANSNqxVpwxb9+gLrL5vn
         NjSG84czDiqoAjiLPehS+QDzXKP+kPkxCqau+MQxgyGu4d9GAGn23T4WvSihs4ogWut3
         4eh8Ao8VrprXAMBVJnqyOM6noV/Nz/iF0OuWQ9O/0NnjwPpMWW2XnERypSdIq6A5V1gF
         0Gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411254; x=1797016054;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RXKtU/j3nEcAaPp9uLExzOYeZ1U0xQjVPm6HwKIEgek=;
        b=TSAFrzO1nh0ulC9/hzwT0e3tQXwdJU5TmDtggJMjgMdFw8TS2yv+huGAc1xB0icek5
         fBXkKf2yMyv1577pX3hvvVDGsYA3zGMXrDgvPzBf4Dkvjf48tZgl5BSkbhrCGfodrerQ
         G7HdCe/PcO4+xkG8QjLszdApZJCD76edO4pYiiyN5fiEyZUifAK0f0V6HdvmW1D0FUHi
         fWLfoTvar7qQnlDaUfRAdNtIeVwQ/uukgdcJ+cDnVX4kJyFmcL0s28Oz0bbtYVVrwuJ+
         6oS4orzBoWH9w+KuRSgUsRIKSWWuCaMj8R4uxtcCMVDLbs9HJN/2lj52uvBegxfs3wGR
         0SBA==
X-Forwarded-Encrypted: i=1; AL+hErHbYia7IPncsUt1v47fkqGgzB1NR9awtjKlKv5g4V6FCxg9FdL9ZE1Zmpz/7AW/hHA46IuhsFX+5zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH59Hsem2sGmBGsBemWbnek8KHp3g4pp/S8iOBiuyV7TeZPeDMQ
	XvwdN6Hf8ZgIn7NAVI/Z6kRRQ5U3CQQOexozKPnRTceZgGQiivmxYMpjuZLf/pyWijPQmro6KTt
	MdUu0R5HG8JU1hVOQO6L36hfj6V5rcPSdxmewwuk1Bo3X1br1bxmIkAtU4K5p5uG31gypUnY=
X-Gm-Gg: AZFdTZclHxXEWOGZDKZixfeEBtPdmHCJfJE32sI127L5XPnr8cIsCO3lsCNmRw7Ic+H
	ztI/f5cvXxDfbRw74bzDancx2IB6rwASi5Qm84/IikmNaIfi+r1xebOPehUUo7MlYAloqit4CV4
	xb7cZPr2DiLbOmBd9+AWdUUPHoj+Z/5SX4ZRuQkJtjrYR4SDJU8dIwJn/W+0wyP1JrM/1HorFyP
	Ol6JghtiBGP3jKY04Dnyr9xS/SIwgVRURMZlQt9NeLPzX1cEB8YyLH3YPeBM+fKX8PPxLIbTKA0
	BbTKUcc8Dh4Qu8XLZukYlQkK7hlJDE8AAJIvds9BrbAyo5oyYXh6cj8C/WpNAjsGQ6z5yd7X3SW
	M8mB5IhbqqXyuPr7QUO7JRPvPnWTIQ+30cy9g+vSIAP+ztG96sCQRxFho3hd3MBF6PEDAn27+wI
	NCSUF8wAUJDLJbHHEooXTwZBOjMW+SHObrwjACkEm476s=
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr1699939a91.18.1796411253631;
        Fri, 04 Dec 2026 11:07:33 -0800 (PST)
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr1699918a91.18.1796411253125;
        Fri, 04 Dec 2026 11:07:33 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm5295946a91.13.2026.12.04.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:07:32 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 00:37:13 +0530
Subject: [PATCH v2] clk: qcom: negcc-nord: Register set_hwmode_dev callback
 for USB GDSCs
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
Message-Id: <20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGAPE2sC/3WOQQ7CIBBFr2JYOw1gi9aV9zAuKEwVo6UypdE0v
 bsUTVy5meQnf977EyMMDontVxMLODpyvktBrlfMXHR3RnA2ZSa5VELyEjofLERq4GzJEFjctbo
 0jeFbztJTH7B1zww8nj6ZYnNFMyyUbyPgIybT8Kn9RMm7aIRU2dAbh1kDFKnHzsJW17VRjZIlV
 2zBXxwNPrzy/FFk2r+lowABsio131S1qlo8eKLiEfXN+Pu9SIed5nl+A/sRufQSAQAA
X-Change-ID: 20261204-nord-usb-gdscs-de8fa4cbc070
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796411249; l=2466;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=aDC1VP6UOCGCdK53iTqdVtIxgK41xwQ2l5HO9blCeR8=;
 b=83gT/r3lFbaOHRCuTL8z+ki9+2QeR3LFw/XJZBjjEIoNGA0pNoRw1GX5dbhYsMrOYaCUj5xs5
 cyhakW50m32AVmYGiSCXdF9FF7nTe5JbQuH/cIU7aoDC1CgWBSgFAmR
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfXwLoeFyT/MvQg
 POvdrOYJQzlEcfXdFjDBf5vq6jOIBnUoXZCFiQt103ZrVMVOTXbwtH5fd6OJdpCkp23rirgWvk/
 okX5WU0BQFzJhA0meHCTQC88uMRJ+RW9Be1ZhoFiNHMxJ86QjaLrpZHYmL88kbI5gBfGcYn3RBd
 IjD/PpeGBpzAA3e2J1W0VwWRsYyajx+QRzNufjimEIdF1i8KWFemwgVIEFE2dBTMtdoc7kfHy1x
 UTKZftmxMj0/s8zeM1olmiSwpGOhOdBaXkrmXd4ARZG2PRAAFqmM1qs+vfXjrMQNIh4fUUfLRBn
 W89evf27sUACprfCEc/ZC+V2wmtCY8Wzx0zBGwqBG3D1VCv467knGsQAc2M9QD7WtfnnnbP0o3g
 CftNOnfHTs8hL5JQy0TAt0e02WagPz8ho7CH4gosr7t55kvPzrnl0F5j7hWFKx74fryXc/IsPwQ
 GwauoBMv4MeKCNv+vHA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b130f76 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=32r6SAiQXB6oHuvut_cA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX4XwZG65FNWhe
 SIiEnZtsI+pLAVj8ufNRwfwko9vokEKT/YpvrQxHuTFW+WDHuPZheLDa2LNJi1y2wE2wixL3AR3
 QqygRyzhXuf/tKzth+5GMnt/DNLA4T4=
X-Proofpoint-ORIG-GUID: NSBumB-EKtsvLQNSCYIBtdTXT7VsYmaM
X-Proofpoint-GUID: NSBumB-EKtsvLQNSCYIBtdTXT7VsYmaM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040076

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Following up on [1], this patch has been tested on nord ride platform.

[1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
---
Changes in v2:
- Fixed commit header : shikra -> negcc-nord
- Link to v1: https://patch.msgid.link/20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 68ce4d6278ba..8f6a8cc8edc7 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

---
base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>


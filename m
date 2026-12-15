Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324434;
	b=eHO1XS4tIVl3+4lyOYq1IrR8DsGxDjMWZOnezVx6CcpCzUWA8y1SXBTgTi7r20uM8zVj
	 FS0dSHE34P/TUCLmIs1zVooT/oEqxt55lbVLCsvoitorguZKJsJhKTPCiDc9VOXxTCRnL
	 MAdiQkIyJ9mojSpErdYvWDTCdp+6YgI0hwp65H3nCGh2YR+AHHyuXjTEyA73QyTyw3nwU
	 Nss5YwzUQ0qnadjNQSKXvJp0r7VJTnAKrmBNTw3y19/zOiadzTZPcC4n6mNC1Rge9NAy8
	 iL7ZO9kVms82zgTqys9x79vRXL5ZPGS+Rprh8jpmyzGk1G7ZkqHYQmS8RxjospCiQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
	b=TITYJqwEEW516cLpQUwe0AW7d/FL4Cu7zjymPNAeftB4rmgyswyFRyxVZhD8eLg5CSso
	 29yW0RGoutrBRvaVdVdUD9tphJgG9C6YKiWpJaV44a/K3j30ni+VjZP6Nyr99XqVaLBH5
	 gChCP3S3YArnz+b4ari/kbDu3wV9Ybg3FetnxBK0sz4PU8+upD4ilw1rXCxweWMqbywy5
	 XYOIHnQaNnOpRkIB5gTPIUOcrtZHBv1DR9c9O32gb3wIUqUjO0VJEsqtw5avNrDeu5ZKL
	 qg2p/Xn9xXxsDWX7IVs10mmWph6WKenA4KpofctkMxM1ioK0JA63+YcmqKGlKuWMPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194FF606A327
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tupA1465427
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u0e1OY1ZqEtCw76RtYXndD
	Rfctp/65cEYJ9oar+NOso=; b=IIffgQ2r3N3lP+4AZAuwx9bAwuGCqaE5pUCPAX
	tEzG7q35YTx3bu5pymG8r4NYHNzE0g6IU91isKE1WOl0m/c8mdbeetQYDqxLTQNN
	ppX/a6UlOwTrpAy/y9gri6OM968v+rLeww81mdpAYkg9n8HFNGMAnw9yuWjjFA2T
	LZ/8BX1UZVU3TOEbY72rkDDqXkPEVlB6llqjiNdT4gxnbangmLzNPJfLfCFPgaaI
	cLi70kESrI6jAYdNffiPWGcSxcVGwgvB4ze6mc9R7NXbbxa5Q2SN4wpp36AVvQ8T
	tFZtZNPP1ohL6kfF7An+MWAOuOsx5QIta+PGq4aSgSrsZB2w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40udy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so8827791cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 00:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324428; x=1797929228; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=M+kYZNJ9rkhtUyN3B+ymOuRzf6IEISPP8WYJZbYw/n6wsBuHsUkTSBKnBxcwPsw0gq
         FV/BX+WiJyxZFNRKXzq6LXcbtxkIZU2DrEc4rJltVAUnoVTeSv+C0wKKdmqdPvvSitrD
         jo0Ho1M7ZmrMLXBW6r+QeXXsup9Erz1mHW/D4CrxcNQiQw6+YXznUN4rN0+ppOBsF24Y
         8Bim+jxTVL2+J21K7HEZrd83sTgQ34+WfAAZALtD4BlPsmYqE0Xz8mVD0YTDlamMFuok
         RQkv3kcTicbYvbOlaNAOwgWbwoQOKLkjyldmAxfq69yWNPLXMHPNtd8Zrs4Tr6pks5NA
         5RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324428; x=1797929228;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=esgE1gLsvruVxBU0hFiBrRFYUiwTWAj54kLCaSavvFm4JPqI5eQcFES/bgw/GxiecE
         kpW/IXk8KxxU026zp8RDpDtWHvqr2S7MBVRA2IOw/UhGR+LnWng67WQ32KEv9r8a1Te0
         OJDSwans9jI6dWvi0mjXw6X2dDQIGhAAP3PeT855BbKxaEOgOAvC5JkpShmhQHGsVpqX
         uhQjqKSinT1F3kmXLPV5hEt7gUpBIv+ctjL2VyUKT+rnbR4tKA3TRJmMaJcPzXGblrFa
         YLcEM2Ez7RvoY8gtGTy6Ry/uDo0/ssPc1mPaasBfd/YZN1Wfyv9k25Nz/VHO+F8sOpUN
         /TMw==
X-Forwarded-Encrypted: i=1; AL+hErGHIEJRxfMJTcnR0LDQ5EesJz5Np8k3nFABcAZ2kOMqgEwWg9kOeydqkSR31iVLD7HLHnjiJV6wz2c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LCYZ4PfeR0NxjFlMw/bhjIhtTXU+T1Rb/h77Mg0uBnV4Uq1pE
	0iAzGKEZIo64SftYATBF9+byq3etknNVCo+Lym31MDn4SVe70IgBItz6HY0p2VL5Px8K191/gFv
	6OYBrPCZxfT4aQQRRz3nx737h4g4dlagmnsw2W5Wpy19ejCp7W3WGsg+reWdMKH69Fpo54qg=
X-Gm-Gg: AZFdTZcpE996bgVSr4XPT7cfEv8PvUT76PZOinlANgyH9wiAV/Ne7I9bvtgZMl8jXu7
	cXbKP/s1GKdKYLz+Q/tBbzg96MMm/DkrNKtRXMVnttVGO+VYSCyrsAMF2MId0VZNFMw21LYhMjU
	d5sG4iYY2QN6JGT1dj3rwp+DZZ/WJMt8T3AYAh/n8T7aXji+aHTKCEwthw2zfGW4G5tJFiFay5h
	cuAE2bKIOFyNKj3z82tZGfLqdSjPu6zjMA8csTHcXV5Y9hKrJGSsT/dkYCYIFTgKX7LeolyOx3e
	XLjnAS4K8HX4LKTpg4/Q9YFmFdnlHHsDqbs3F7M7/sU3FFxllMmqOCFKCKK1kZWFogFa2ifD5JT
	icot6Ygk6xbQ9BsSo+7D5tp/jYegfYr0EtIpb8jIlBF4sGMuIrP0dnPBOeX2Hi+36/Bo/bQP5CH
	ghKc2RZYMJ9BVHiHvUdA1GtYJoEmRrzIJcbR2vwteivGnJUG4h9cex3n0gP5gDA/33tihruAvZJ
	A==
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25280021cf.6.1797324428318;
        Tue, 15 Dec 2026 00:47:08 -0800 (PST)
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25279711cf.6.1797324427867;
        Tue, 15 Dec 2026 00:47:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Tue, 15 Dec 2026 09:46:58 +0100
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIL+IGsC/x2MwQqEMAwFf0VyNmCDivgrsoeSfWoOVmlkEcR/3
 +JxGGZucmSD01jdlPEztz0VCHVFusa0gO1bmKSRPkjo2KGRT/WsyrNdnOIGVkCHuUUj0lJJj4z
 i3u30eZ4/Pn2on2YAAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iOzKECejPPJf/tHqHAsfUpJixu+gnVFxIsfn9zKFr5Q=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6G+qt8LWBEF7Zwk07ergIOqnwDJXbnO0Aae
 tz/B8Qr4meJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+hgAKCRAFnS7L/zaE
 w1ucD/9q+TJa/j1xdXGV8hV5sek9+tINdrIdiiR69V0qAa5TXRW8/4gJnPKJgRSF7Fwfz2p9+NG
 moekfYVYw0SvUhvgqPAjd6lf8QOysvJf19ev5gcXBNrU7lPn3o0hz2qsjWBze12kUn0yS9QaSUS
 QczjfxTiCbV+Hzxmkb9+T1lbqtYOmUc2FTKqgo2zEqAoEF324KW8kT3+mMxegbNdkxBqVOXqLdw
 H1BwCJp0paKCxbWwvY/f/2oh5/43O5XGg1Hx+5O9v+2xjY2k0ZaNXLvb0TIcIE/3vOpNszOxdsP
 JtIJ845CYy4OMTXvz8J6ag159RcYnxAOB5znZz7VbaooBzu5tJ5vIABbXnLG2Km1laj6xlELnni
 hTW6NLU5KRqa72UfgvPdFwNjNwzQOH4vgo8C9pjM0CnhLQ5lXs07UFOHirPZkhMWf5qcQ+MQ/W2
 CvcyZB5A0WhIJARd8ZLk6gWsqS0y4UVhekW9mAi751ftHEkzqmrmnaBL9rRO1pcLi6G1srojhPM
 4G2cSD1eUuP3Ll7izo6QqAnUpNRxtH4zWpzpJO+DdZCAjlJvZwGnj10iwsXR+b+McAixVoXauwq
 P15/nsxcMHOkDk4BZMVtfVRQVnyyKKaKwC07QOC+fNmNMSLxaF65eKZvebbw1gRAKbgHKOnM8nK
 9MupYOzUl8L1zNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20fe8d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=bqLESdKpVU5AfTaLRPIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: cXhrk9_dmIYRxIolpUYF_QhEy8DMuaTA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX4NpcOrkRHJw+
 joKvjhY99U1Doy/+UyouodJ+DPqakD2ADTSv1kDQ0H0YZuCGOB1rmhpOqjb48GYP9coOZLzkkXS
 BHzafGGBa9xPGcmi6sVd17ZtOGd7lL4tPkOoflY2xvi9EjysdWO2tFT6TMJaGXKmnG5Ba+QbU+I
 5qzhJqG9b9HM+4bBMxKTx8JgOLDjG1OHKgfz60V7797PSgfgNYDorh35Uh6LkayWBG3PoC93P3O
 Qp/j+YPH1MhsLbmBnSWpbdJH+SXtrO1ebQoteAzE7wnR+BDz7ErIlK3qYUqculGIO6JNPbxBZoA
 BBqLLsHiFmmYUJP6evr/E11BNaMIFA8Sq4PesOzk0LSppaZYy9u+2SxiZ58L9P5ZrAkOy6lzk6k
 /JvB4V+JgoC5D2XroFaHH+H/Eq+1FlN6c4meCX8g3NQzQ1bADIZiLmOvGrj1dju4Fz+X/w8eX+g
 JRna8IqsOIhQdi8oXLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX8l+hd3wQmSLJ
 vtoIYMzaUje1z1ABQPUtIkXglzyvIqjTDrod7DSfZIpQh0Scf+YHPsAeUAktUL4C86fFnt/tev2
 +VOP11nTmDHw1SeAnHEjLrWOlmRfvts=
X-Proofpoint-GUID: cXhrk9_dmIYRxIolpUYF_QhEy8DMuaTA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

My brain must have done a silly when sending the clock drivers and
neither human nor clanker reviewers noticed: on nord the TCSR clock
controller uses the "qcom,nord-tcsrcc" compatible while "qcom,nord-tcsr"
is used for the syscon provided to the SCM driver.

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. This series fixes the compatible in the DT
bindings and the clock driver and must go into v7.5.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


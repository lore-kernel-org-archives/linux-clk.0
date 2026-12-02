Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210891;
	b=5n/Umxb1IARnAcvN8Zbt4rwVr0zw579tB/pD7lGDQrJVZImJy6CQvW3thaIwgUnrtTKT
	 flQ10uufO4ctwlg8dy2RV5k4IutQkrxr9MjxJhDO9+fX4aMMZ+kUpn0NzCTsRp1I5xbhd
	 wgX71q/+R7Fa+GXVrg+qbbcPI6ifv0EoLEdtpEofogtjVQjnOOBeb7EBMy5SXEOrg69dH
	 aAcFOvTMKKswiKHYdjGEg8jt3uh2f/tTv2wXDIbrbEljnDf29WkN2BCUaGkmBTBfAL5Aq
	 n854h1I/9AHpJK2eKcl4Y04ZFtibOiDDAF+lmk6fWT8UlS/TIC/s2IR8PxHGoWJYDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
	b=K+a22kTwNm2u3ak7QFfmMNMNqpE5vKWg1Og/iTpVRhex+E2lV0XyaG1qa37BLHo2weCS
	 rl9XBvwEbFjLtwHpsDvzrSBPn/Zr6Dm54puKcHmdavxTb/rbmPJNiLqK+xY2FqHGvGPy7
	 H4P7pALfNrdaH20mopETpeoYq8mKLbqSKxliNqM9vS7QWD90PqyJs50ngJSHaHY9ohEyq
	 7iWFi+lrF/G67ew3PWB2Iar6ntrfjjaUtMYpA1hWnvZLBDh3UJNVuao+vaQBRu4VyQQX6
	 JvucvC45syH4us/JXJqfYmqFymV7DBxaeI2lXYSdFgfITTylHbe2I6rw2NFGIGechmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=heuXN8L2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adqyAx63;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B1B606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 11:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=heuXN8L2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adqyAx63
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5GL34159796
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 11:28:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h8Ys7Vz1Nl9jv9heyN3T1C
	6swSM3cOQ9P4HTEPlLWMk=; b=heuXN8L250uwYkFrh0hPgkL9arT+Q3Ak1oGLwT
	xZwsksDV06nltO8c71KwRJh6LUSeLFQQoYxN5GxcLsa2rbANnk00mkRJRTrbnMB0
	daz3P3XM6Qov6LRvEKv+KQd87YrHAsY303Rq/REmSs8DRTz3KbfxYoWIOQ+a/jtN
	tU/rvY+/NQx6hNUsPxCci8+CfgZzKfLWykcm0kMBSH8/glvz8trUOAcs8I2j2Taj
	pJqnpaIGlEwqMY1Vrnig/A01ff/+nQIzA4bybwvJVk+hPdj6Z1ThsGBZB/nUvwlj
	3fksyDH+8ebS6xZ5Q469P1JXauWA+N5GfsCE+/DYQxmcEHRw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a02k6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:28:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f6f4fe531so1982485285a.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 03:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210889; x=1796815689; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
        b=adqyAx63GBJSazr0AATymzcwt+Fq1loDSEZBUXSJYN+6FTqjbrWFPB4+aIv5+jJLWK
         HjrvPe7yQh72rPieg+/Q46WrDGUXl+INo9rE0963yyemU57BuGjaNaM/teNafV6yA6yH
         uK8WkQ0fJ1ZuIgBDaLfkkQbn2XU7lVxBSV3fTSPMsLyqxfZgoyQ9IuubQ45wOofCNwNe
         t0Btml+uAF18fE/yFXw4jNqLOwUkSpBJiFUSf4jY/71Mw2ZDO5TGioMEB1Yb817DUslB
         C0jRgROL4xl3hZj8BMWN815r39kwWKCdkyHvM/ljXoscFN1oYMg5WfOVxLEWMN+i2UKU
         tPbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210889; x=1796815689;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
        b=DtCEpd7h3QQASN39E/wmxj7XT+EAa792MDH4O7khfljryOBkwsrz42Ue3b4rLFpPXs
         yxZPzhH01U705eFvzV6zaM7BZagb8P/tK41y/lnTDmGWqZZ7Ql9xCho6LzgOTeykP8bU
         uZ1RDOfg4qUWPNXbvbrm3mb65P8aNX06dQLb4oS+fV0MJ7Y9YYT30EtsCA8i1VHlaEBF
         g/n3C4gZGD3yh542povSBNMgqisQ/6vzLQgTJ020NxuXBAj9Fl76Bd/RIh9ft4r5jcIZ
         r7QbDJVwjJG4Go+Z74r72YyZMZ3zo8EoQfSVeEgOVQhpoxsDRdoHLuY+uhO3OqFdBIB1
         KHtw==
X-Forwarded-Encrypted: i=1; AL+hErEa3f1h36KWEsWwSojYBRG5kcK5fKa5Sm/1UA72oTCc4cDfJY3RTFzd7QD+ReMn2POWNlBzFK3+PXE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7JHtYey53+5t1qaHxXv6USo2gHoNq1gaLw431FUDVJXw1AgPC
	ZWaaAEEjrvfwzdgqtTGWOAP8zBUqNwbI8aH9sZTDLe+hYCRIqOEvW2sKycu7S6jJ0RwIUuoabF3
	0muXcOuSvrG339wY8C9uefHbE7ySq3lsWJEyY6Mn0AhAkSnoqDeJNPzDS/2Kfhqc=
X-Gm-Gg: AZFdTZcDda8xYRm2JUmuAa1ocNmNwSSQydrrTbEmJXK3d+QodGsvVZrt7UHMDJ/6ud0
	GxmtcOGHnPueLshDxGf7VIDPbWYR8K+1Frl8hWRtAywyUHe+4kfXvrq4qDE0kPtSmhIkMKVlNnd
	lu4hwSTV11xTk5xvXgpFsJ3Qef7o0h5HF+6H62xZ6QUFB4sX9NAQMZyLbTJybxavPQe9VVsYtmI
	UVqAH8ulXN4bgyYkqIok856V1feAf6Qpl09oCf+5LGLxWB+m9CfSfzqgbYKPIwKuQq34qt53R6g
	Sl600azunzijP7M53uWFXr6OtGQwTAaawKim2smnOMXwtYH8gLJGBoe1hDu4H6VZQIwSM+sf2Tq
	vFd/eaiWxLRhB16fF5msspWpNojc54s8DVwPnPECv5v1CrDG8r7itgMxLdxeX4zmD28NmnWvJ2A
	bRrh9mAvP8ldU6LO3z8k+p2NkR2dHv6Hxn7uSaibm8Cy0tOyPw9ti2dil5i5EGwSY=
X-Received: by 2002:a05:620a:6603:b0:949:8d0d:6f66 with SMTP id af79cd13be357-949baa15529mr6598578285a.68.1796210888975;
        Wed, 02 Dec 2026 03:28:08 -0800 (PST)
X-Received: by 2002:a05:620a:6603:b0:949:8d0d:6f66 with SMTP id af79cd13be357-949baa15529mr6598575185a.68.1796210888521;
        Wed, 02 Dec 2026 03:28:08 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/6] clk: qcom: add clock drivers for Qualcomm Seca
Date: Wed, 02 Dec 2026 12:28:02 +0100
Message-Id: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMIAEGsC/1XMwQ6CMAzG8VchPTtC64DpyfcwHHBUWQSmqxIN2
 bs7STx4afJv8v0WEA6OBfbZAoFnJ85PKWiTge3b6cLKdamBCqoQqVLCtlV28PYqigxr3elySxo
 hLW6Bz+61ascmde/k4cN7xWf8fn9O/efMqAqFtUHaGa5Kczp4kfz+bAfrxzFPB5oY4wc0QoRgr
 QAAAA==
X-Change-ID: 20261126-seca-clocks-28e44d453241
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2234;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=euqIPOQ+zJ3BSmFQilOZBZ1XDB3PbnK9CcxPD0Gxcq8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFmcxok1LQCTzkYvDMC19RPafUX8HnMECPg
 ZfgKJvovIuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w1eeD/9eu/eHgldFNp9ZJ7sykfPCHw46/lB1shfWlB9Tf9oZlx8Xy43S9maANvQL1xrKJORqT5o
 52KWi/wIKnt2n4R1LsHog6rg5yGu9iNPijJeuSnQRYvZPhCLSGPZG5oHXRAyA2MUlBoeiyG2nwv
 72ra+gJrKRmkUsbyz05JNhwbSnZ27W222MG4gScHdsecUWUjj0WFAH9AT4zXHE1dOGT9iagJmaJ
 1Imy2TUsZXBPHCUZl6jc2is3mmkO8wwuPqPocMvGMxe1lyZ9cSEAfJohryIrtHRPePfcyKIs8OF
 J9fZpQ6K7PjNLRMualFBzITNoAroEizFiPGZzdk3C5CKzdytCczIdV8xgLsCk87vL/KSSSr3Ga0
 WR1jE5eVNqwC8auHUwOiMiAX5Wd3doRZh6CnfBjUK1cLe0EwDr+IQPGlB7aX+jbTLFugoO0x/pW
 CXfwSBoU6cOPQfAIC0LmGp76kUURZUKZV+AWoDxKVq5xiT+qvOCDa8bKNTcsFRV8SzEZTabA/yE
 H8OHqaQu0qvC80d26K0i5nGDtD6/TPm4bFT7LG+53d/gzAy/EdD/Wtgqx8wAEpyk+6FKqM/eUNV
 FpBCsS/5YJGJwR738oqZzD73bH+lI/SWhwnkXo2RjiYTnGOqfNF++9sjXFN6kzT+72OpY0XZNcX
 iWLCzN1kvgjrPug==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: cYHX-1CxRgIsdKEvFIsjmyt6fN3OVeq4
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1000ca cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=-XzS19HzVOzAFnU0YNAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX1AlD+Z+XHfqw
 ByAER5SYPaquieSHtabcvTtzK4im5DDDM+Vz6b8pRxSauyd2Qok/MxnJVfjU0yFMGvYNXZk6I9Z
 s/Ewgadzrh3jsYmpLOYxGS7AbTPPfQ9PUhO2aiSY7J/z30dMmg75BUzCvA6HAtr4YerkcGdJm+3
 XB57RMjxyPmBTgxPYs7AeOjCF+k5tB1u96dCMmMRGxXMvHyf3NFb7hp4LP+EnbqlNIFDqRDtiXv
 sU/ux7UaqOd2ykYJ42gSIRcLnYUs1nxlhyQQSb1CEOgdlwAHb+fNE28SxkEpOPeM17Naon38EhK
 t3hxAVujBJKQijj8g9c/kbIbE2bBzdRHvFB6w1SdpFsqzfTLuJ4wSJxtCiS9quKRh5Z7rqVwX9p
 Gow7SKJ8/gizVKQfxtlAzDfIFkCkumPJj7onr/o170FUiuPoj0vJM+XQoLgMyfy9Ret2ZREYhYO
 TaHCtEkrRbiJERKQkiw==
X-Proofpoint-GUID: cYHX-1CxRgIsdKEvFIsjmyt6fN3OVeq4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX1Z1nFfccVp77
 9TIaMwWWoYvYdGVMPkNr68UWNDOKGzIecuFqdW7fZ82upG+vOq+uQgGiiL0kTSmT/bBwflAgE8x
 2gNod8/0ZD/AS8nkeLyRZ46X2HmpPyE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add the negcc, tcsrcc and nwgcc clock drivers along with bindings
documenting the hardware and update the RPMh clock driver with Seca
clocks.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Reuse the existing Nord RPMh clocks setup for Seca as they're
  compatible, keep the new devicetree compatible though
- Cosmetic changes in TCSR bindings: don't mention resets and
  power-domains as there are none and move reg right after compatible
- Collect tags
- Link to v1: https://patch.msgid.link/20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com

---
Bartosz Golaszewski (6):
      dt-bindings: clock: qcom: document the Seca Global Clock Controller
      clk: qcom: add the Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca TCSR Clock Controller
      clk: qcom: add the TCSR Clock Controller for Seca
      dt-bindings: clock: qcom,rpmhcc: document the RPMh clock controller on Seca
      clk: qcom: rpmh: add RPMh clocks for Seca

 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 .../devicetree/bindings/clock/qcom,seca-negcc.yaml |   61 +
 .../devicetree/bindings/clock/qcom,seca-nwgcc.yaml |   69 +
 .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  |   64 +
 drivers/clk/qcom/Kconfig                           |   21 +
 drivers/clk/qcom/Makefile                          |    2 +
 drivers/clk/qcom/clk-rpmh.c                        |    1 +
 drivers/clk/qcom/negcc-seca.c                      | 1458 +++++++++++++
 drivers/clk/qcom/nwgcc-seca.c                      | 2138 ++++++++++++++++++++
 drivers/clk/qcom/tcsrcc-seca.c                     |  147 ++
 include/dt-bindings/clock/qcom,seca-negcc.h        |   98 +
 include/dt-bindings/clock/qcom,seca-nwgcc.h        |  144 ++
 include/dt-bindings/clock/qcom,seca-tcsrcc.h       |   25 +
 13 files changed, 4229 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261126-seca-clocks-28e44d453241

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


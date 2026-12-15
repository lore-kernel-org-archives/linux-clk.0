Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360708;
	b=fwj2I/iggD+lFLp4BtRq/1CiBZMHwpPRwxplW/38QVqtLVOryE6NSyDBOes7zHmPxMOm
	 uPOD/nPYFj6fyMA2OtJn+pav5hqTF9N2CMp5/F5vBvAU7fFxCjYQv5s7V0uskIB8uPYa1
	 pe/XEJEf0q6MbGNmKvugAiRMwkafdOvTQdC1kBpROM/iFms1LRV23MIe444+VIULsY9N1
	 ZhCCKyniMy35OVD0IspuXGELFmIy7UmhSkDgv7Qn3qseqpK9j1WsP2cOCagQrXcPuvQqR
	 B+SYmq+mqWgBz/GNioGTox9ULsAe0jomx/YHYADCAkKYMCqGjNMURRDan3MuDq33FPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
	b=sS+AkHOzlaC/AwBFW8iSFIpoD0vXqtSoA4e53EBGODUYzF8vQ0zZS4JDbXylH1Er0Wax
	 351TzxAiEZ06o9K9b2zmg7hW860/8YYMwG2iTPS2j4M/PzYB04J6DJsGK5l2w04lD0kRa
	 Vt3zcualbpVqTGtxbzhYn8L9liHnexq6MruttG3g2QJ+bMO4wHLPcwFqQ4a1didS9Psk5
	 7QPZ1xxqNz+FbFLZ6oms5+5X5BtMk4ZK6tQVrW3wUaTSKz7Ob6BuQ3Q2EDvqe99hZrq8B
	 wDtikUCDboextm2vRbRD1AdOW/JqvqoOt7VF9eo4oeThnOHKkqP8rdlcCBiPgxcb8UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=giIvzvUd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqG2st6X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8AC606A324
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8AC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=giIvzvUd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqG2st6X
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdf33730646
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ThdUglU7Uc5pbPtt0HmgcG
	aQTqoMuo4FR4b7SN87wtM=; b=giIvzvUdtI4ibBRN+vn1nRy47GxU+wlt8tjLGh
	IQUUksj8zTBopevShUEY4X4P9+YnKTiD828Dm9/U9FfMpwNPAGtqwJ5dZRgLUU60
	ZYMwHAQ+/SUlZ3fHzo2MQRAqzVxobnV6p6TdHj6C/6Rl3oUpK4MJXOwBX+Mbh6vB
	VuoOIW/pDpCzrmBrayDCbEJ2pJNsVRZ0KJWyUqyYLoR8P+A8cjF81TjTKAYEtrwd
	wABNkRXk6Vy5PurWZDvg+r3JwdJBxEEyRjgto3qpROHce6GFdpFYjDcFBvP8eb3Y
	bmLtAk2BODU1ZSocmNrvhjqGF8VdqM5dwN3qIQMyZI9HW0vQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383d650f2dso17636661cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360706; x=1797965506; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=RqG2st6X5KjPTlNgeeCAyXkx1YOa6gUfo5Lo/Uk+dbPHcH7inYamc9T5WkgYRjoyL4
         7LCExYIv90V63iSTZ/tPJn3eMrdfWeHn4ehsCrvGv+sNROB97f3zllc9ZcxAeaBvX1z6
         Ks2mYEEmh78boUteRW/9rJSXBRxIHGJFt5Yp68CCuaAiSWouMXsMBemFVP34ZBQRu/M6
         NKujnzbjbdWV65JiqY3yk8mSOlxUypPghYjBEDW0rRFOzid7pR7tiWrssxUG4gLNfVPG
         qWne14f3S0oXIsqCSzmIzMJgwvtfJ6F7/8ef6F2qTUG1OqUSe4Fsv9cA8x8JsM1M3rGy
         xWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360706; x=1797965506;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=GVHef3End2QQ5gfqkCawFL4w/eLFAn7ytfDfkF56yHcsUnSxN8pKcaTH+QjjGMkgnN
         VH6qNg+4d63kpwiNmryQJn4AQsX5/fI5/veiBwHKuBdQXqaTp9diYOl0y4Jz8gYWSUOQ
         vf7ApNrSJsSK/t1+rSF6gTEwJgLHqeMHcDgzFkZhSl+2u9C4PwJXqsbPrKQLojHQl//P
         BQeP434lNUX89bEMQIz60AplwJnXYByU4X/UmBGMws6ue4hdWpRHhD/gY4dbZvPvROyg
         FsnCJbd1SgqVRL3jLW4lPM/jkpzmieTh/3XOPqaqxfdP89cLSimJ2cG5/KKjsLtPGdDp
         Dk9Q==
X-Forwarded-Encrypted: i=1; AL+hErGEGkwiw9zXyjGa294tFguZaG96mKhZdRXrFb3CFsEK/Sc8CJa+oTzko5dzxPncNBZHXyjxETOWA44=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7GcS/M1uNiqQBlodgK2i/jAEu7451HcvTSLJ/rP5inbfXzlHf
	xTtkjGXsxs1b26bUFzNaaqYtMiOITCMJLFV9jJLoV9R2yQUepq9GMo3iS0keu+FizBb71IqXuz3
	IlByVv2Uwyp8yEXAFZgFYMvEzzDPJ5jrK2ag+0ijZr1y/1jhvPgYiwVB27R3trGs6xAKcSes=
X-Gm-Gg: AZFdTZdJodtcOMQ2krm6hnMWHnFDyLFHJgsLkkC23QFJ9f1C6LoPgaQVrj4CoaDz3PM
	KX4L3WlLXbglWo2DE3BFzp1B7xVdOi7aL1lcvwhPiMQGMZUCfbsg+4Gv7xJx6RPN8T7KAUPGKB9
	gerhKfBMjh55094Oac+QmphZDqpXpDS1YIv3tSb+a0BN/PicoBmaK2SKe7EGHRPA2EDceBbboWw
	016qXIa6lg0tojoZFUNaPyZqhnOqBLt+KXnjuKYOGqzEMjo8VxYNcbUM1bpctYwfsZIeFZWhsIO
	6fNFHkTML75yVLhJeJZbXL+M+DwlKd8DRBWM2f8fsF2/ZGYeL8Ry5t/9lXDY870VeZukn46nX7p
	Fw6Q37u1VGT7ct72DCN4HOCWd8XBS5oje87sPzxV7aVPs3mVntWsHhXtLi5DSyg2qPtAk2Avgys
	ire37nGA+AUGDcVq8Mk8t/9dUoZKIGE95ABdMd3sV+jzTHLHpx2PTDTnT3xbKfJ8UzFO+bFUk9
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4566581cf.16.1797360705919;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4565721cf.16.1797360705306;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/8] ARM: qcom: msm8974: enable HSIC controller
Date: Tue, 15 Dec 2026 20:51:37 +0200
Message-Id: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADqMIWsC/3WQzW6DMBCEXwX5XKf+iQFz6ntUORizLq5qSLwGJ
 Yp49xiI2h7ay0oj7cx8u3eCED0gaYo7iTB79OOQhXgpiO3N8AHUd1kTwUTJas5owFDr6kgnbGm
 P3lJV8tbqznWVqki2nSM4f90i30+7xqn9BJvWnOdGhMuUu9K+9lOVm/8okrRWmkutas1b3cyC/
 MbbPVxw9e3ZwGzvz74DQ7XhUjGjGcjj09waBGrHEHxqigGu6TUYTBDJStx7TGO8bT+Z+Qb4//k
 zp4yCclqCqUrnzNuIeLhM5muNP+RBTsuyPABvnVW/aQEAAA==
X-Change-ID: 20260810-msm8974-usb-hsic-561bc9dfd757
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3486;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZNYYdLJSd5858T+KAttl8r5PwpndFmVqBRCM7fGvPmo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7GHAc0bE5641Dq6itS75tJGJ50j0NTJv4V
 Pv8+UkzP/CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1Y71B/9dhcuUqe4CIaKA+qQ52Is/5QfPSDtB9mluD3wZPRB+JXV5bhOzBT6bL5TKpLib6hFI0vi
 nABHU6eeo5YaAVOHc3o+SIGzCDK50sp/lK0hf4vc/kaPUAB828EIzFoYg6Fvr6OJOmAJCHSoGHB
 RHyHP94LBrGAkOzvzHuzT7XspTRj8REhBsw7VKM43wo5+4Te9EsiiP3ygbuhnYyXzYx+fXHPy/e
 LQlFqiXhG+SLY1C5nV04Py+yZHC6HEtGoQSIOHyKSvoRtVNo+asTjGrbsjHw5fzCOND1fF8Xa4w
 1JCBzTit1VuzwFiB5qDjJmyqoxJ71+hFY0tKHXnmAfxT4hIJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0ZpzZTt0ZIlT
 vFi2+scFRx98T6eR2KRzNGv98RhPbICsv2KAe4G4j8rHFh6RoljgBk2bpleFSBQNRtJ6GCRqQHA
 +ofi10su5P7oszq1GhJMakCfJ5AsXFc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c43 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=hGm28a_5fu51trlJ3j8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: xH9GG4pzhTsC5t0kmwAdBoB52d4P0o0d
X-Proofpoint-GUID: xH9GG4pzhTsC5t0kmwAdBoB52d4P0o0d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX2xj2dKeibk36
 hMF5yOCtHUjnifJ27KpxaR/Kkl8gEbtbgJ/RqY6po+Qql6wnUf6I0kb+A01iS8rLuIj6bAgMN2m
 3HUO+VsGHiuc2EbtnG9CwaucFIuzsUc7SfnV2f0xFOODwmWm7jIc1YkLn9o9BGR2t2oKcriJ71u
 LDQjzc1k34ftltXBFFFW3cYMo3E9JWGr8WyljUvdxK2Sy9LDAeBsA6IPwK94RkKh9ptyVLWdpD5
 3yg+e3nagZ651lXuse3o188o5YQ+qrtYR7na7FpeAiY0NHCHRnm4zSc+qu8WahBx4ZK34j/Wn+g
 MFGoPL0v45NM3R+Dc4QPkSwtUzCQEwl2PuNSS7PAG1rGkOPNnLi4lP/qCuWeQxnJxu6SH8mnh+i
 8gwynZsrbsZBNF30MeAAXKHgrknchlMaMeyeVoL5oJoy03IQtqppqGkwbcyu0OyKcDNWeslJlMu
 qjK9p7t57Zv/qF1ogDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

Qualcomm MSM8974 incorporates a special version of the ChipIdea
controller, HSIC. Enabling it requires some quirks, which were not
present in the kernel tree up to now. Wire up the controller on MSM8974
and enable it on APQ8074 Dragonboard.

The ChipIdea changes were split to a separate series, going through the
USB tree.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next and on USB3 v2
- Moved the ChipIdea patches to a separate series (Krzysztof):
  https://lore.kernel.org/r/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
- Dropped the asynchronous wakeup interrupt from the driver changes (Peter, Konrad)
- Dropped the TX FIFO patch, not needed for HSIC (Konrad, Peter)
- Attached the GCC to the CX power domain, added required-opps (Konrad)
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (8):
      dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
      dt-bindings: clock: qcom,gcc-msm8974: allow a power domain
      clk: qcom: gcc-msm8974: attach the CX power domain
      phy: qcom-usb-hsic: do not run the sleep calibration clock
      phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
      ARM: dts: qcom: msm8974: attach the CX power domain to the GCC
      ARM: dts: qcom: msm8974: add the HSIC USB controller
      ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

 .../bindings/clock/qcom,gcc-msm8974.yaml           |  5 ++
 .../bindings/pinctrl/qcom,msm8974-pinctrl.yaml     |  1 +
 .../bindings/pinctrl/qcom,tlmm-common.yaml         |  2 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           | 73 ++++++++++++++++++++++
 drivers/clk/qcom/gcc-msm8974.c                     |  1 +
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c           | 50 ++++++++-------
 7 files changed, 136 insertions(+), 23 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb-hsic-561bc9dfd757
prerequisite-change-id: 20260810-msm8974-usb3-8591395891b9:v2
prerequisite-patch-id: 8e31a3323407f373d791f26edccb7a0aa6c51628
prerequisite-patch-id: 1807719c4848d71abb053b86d40a910197275b07
prerequisite-patch-id: 109ff819c0c46ed02dac52641e7b9f4b254d09ed
prerequisite-patch-id: d039e6a5f6db49a6304f29b05879238863f2ec24
prerequisite-patch-id: 752f8e13ec3bd5b0904162e36ccbc1ba8e00a792
prerequisite-patch-id: 41e8b0c9018dd206e07463d9860ab4c4da50d9ba
prerequisite-patch-id: a285ba133088edb9611e52f439c73a615838f887
prerequisite-patch-id: 965d200e08c9d4d6d704fa11ae9f25a833520bdf
prerequisite-patch-id: 616f8448478b447b484001f4ef7397eb76f5069a
prerequisite-patch-id: 512a0579ebc256c5ded8eaa42b936b5ef049619d
prerequisite-patch-id: 6eac8d5e6d66ea0b60f15e7459b8431d60afb906
prerequisite-patch-id: 3a615f05bc12d88af30ef0a4a10c54df3fc64b93
prerequisite-patch-id: ff5c966887dc0934480bb729e2d730d3d57d020b
prerequisite-patch-id: 80439f9121f3cb7d269caa0d2f117f30599611a7
prerequisite-change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34:v2
prerequisite-patch-id: 59a206568e3fd534a3ab6fe170e282a44b3907cd
prerequisite-patch-id: 4fcf5b17fdd3dc62544c00116e959593b4764532
prerequisite-patch-id: 8b1ec789700e345f9e52d9e8c03ec8a3eaf7a11a
prerequisite-patch-id: 86cfc7da1076fce0adb7b80346a684364901269c

Best regards,
--  
With best wishes
Dmitry


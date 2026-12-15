Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347908;
	b=XyYEd0seHVRTGor3Yti9hl3B9V306nDLvRtVStKS9VHkCi/OJXhhHB3dLfuZ1dvw7J94
	 VI3/qPHkJNpw8JJvSmVHj7jSzw55B+FtkEPxUHJP4+IQUjnV+ylFt+cOE2QpCNmR38O5E
	 E3TEACxsymzZhsqx9m0XhflQyECjLPOoPnSzITcT16wkIeQ+dBzkD6Kvd5WB1YnqONtLx
	 jts3pZ6WCWXT1MOnV0/uTVeDwCJxSde1qAtYZ+lWeD4qPGue/q703SvK7s+dintcZVxsr
	 7ACDCzzZlmfECtqqBk94qYgtUFgh6pP5JqsVwlZFpgB2L+r7x+QoCW3nvymy5q77GQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
	b=HVsyBmV9WBxN/ONtmxGJcsZdKBXA+aF7kkbGi4qHyLKLCXGKR1q9l7GE4n7M66e9xR2e
	 2rVEQJXObtv3TepHaz+xRvx4ahwLErChtDXYp5IMLylO6qIqm5nYE2bZt5ypezz1tAkmg
	 pH39peZ7IkAsl8m/RWv5QpFFFtDSEyMEIDTZ0pbJGvDZXIDeZg8R9/HdnygZZ3PMMIOp4
	 CDijvYC2s95N8OkH/4W6I11gpOqnkrfGvYFGM+7WJslnqJsLFgSq76YfxPpNvMKk4HQX0
	 0CJjv33g5Jqc2Iiv8adg18isAL9RNKqzShTSYse297mO0ASCjsOWe0LnsQldmnixcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D512606A6AC
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D512606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6DSJ175624
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bRH0L+3oLOaqHTlv/kKkpi
	Q7tJ828FQmaEShp/5IwxA=; b=pC2L6zo6mBllckQAUmYpVxsQ0xBM/kL4ci9ZI1
	A4GCQHNuG9uYdar5tjNC1+KN9S+rAI0Qp7U/kKfnHKWcpO1r3egNDwfBoxnUMwWw
	bk6tkhfrXlih53vyFIiNG9sVOGt6GdPfMeIeBcZ7dt/PJoqE4Fbn36/AskVKe8hJ
	2pjLjJGlpLQOl81fK7zv7MO734qOY+3Ckp3IrZvvabR4+1x8si8LvnbY/UtxGBhD
	sl2EZtb6YpJCIoZSJl5cryJFKiQFn2FTVhI3dIT7QZ16Ub8EAStmqPenggC5dcKX
	GtOczR1pt8ZJXw7/pBN+eEpmrs8165ncZdA0/wKFMyJuC6ow==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r219-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01759ea54so846128e0c.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347905; x=1797952705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=KnssbpcRtjia2vjwzVxSS9jKWzi8liy2e6tz8LJBvt+sXImevdediINVImv17+m4Qk
         M5+JuJkD/dejMWSvTVvaLUnM4tQTNQktPCxv1TvdEFwo+e+CpnGntmp09Aawp3ffvB0e
         fCOmGeqncmEUa8iZkyGPHV0OM0F7wjJeRUAex8suBQFdLDB8fooQIX9ujncfaPK63FFA
         y5BVFpPTXqpjuJy9PV3UxvSpCCtV8VlcmtM2wAOD7b3/IR7VOoy7fAD7EroSTqkcPIF4
         g0Zcx6fov1nU3mA01nUYW671RHihN96dpceUROuyw8dEOjUN7mK0VxQVVeQO12qUGI75
         MHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347905; x=1797952705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=FIxLkVG8KX+eLkWcb7FsDtp9HAuAXYDHnLFzvzJ08n6uHx9R78T1hbljMZ4nRvNOfs
         TQ5FunrcN2647OxfoGAlqMs0xFfj2UCorwjBKOOpAgifogtUnWcGCOhH/D2ik/Tfqz4+
         yjZio31MeWO+XXZeee9M1053Ja5xxySogMt7R4szaVSsHK1UMo4ROEFtttvZGbt3U1Lq
         JJkXfTPXsXkh/5N0FZkJZ+B5CfrbotmLXV70XDwNKLA+UpJGKXdj+GEgn3X7QFLEsU/3
         cpyNUw6W/1pziVnxWYB2WWajjVWe0ZB78beQ6/ABxEEXp8TO3mbpjB27+hme6SRuY3c1
         /UdQ==
X-Forwarded-Encrypted: i=1; AL+hErF8YMi1EFP1GxPoEcGENAihkxuXubiTn0Gh6muECrCbHGbsPBVKgm1GLW3QjH91hz1+01RP8lqVgU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhlx686AgPZyxoxVyKSIIKAy9K39thjMqBCc9+YTiwT0pkUs1U
	VyRzNYzUTLhzUZkzHH3/U6fr7kmIHjFz+ONGChTkd5TlFc5DgUfu/lyTSs8khXb5OFTdL4idqta
	UKixsU4yGFgIGFtuD7BmRiCxU7YTI53NqatXR7CSWV3aFx8ywo+Rbj7/XrsOUjAg=
X-Gm-Gg: AZFdTZebVd/9bL+Wi/SyoyUQ1AH3IFQBmAMqz9f5KVghQx920tfhVPhWvZuNq+vf7gh
	+/dMVsSFRInoAcvg6WD9FoGqQtpXMaOu2IyQy5aJf2lUMybAOPVDPOT58P7NC6JgMS+/72q3Esj
	5WlFgB1o7AiJzHcfY+CY1rfgc4cfCSKOu8eueNlm+L9hHkYdjPoDHNaQwzOZnnKxWaONymPUhkj
	3aEwB6Bwzkuy2EW+CVZYTXyU6/IInRZRoYFz1tNOnobWXA3agSoKjarsjzNpkzsdbsINj4thfow
	mGBzBVPaAFIcj+oRNErptDOvrc1tImFlNiQsUZjaVLrZdelvn5DFqqIeehz+3OwCJKCNZIoSKTA
	ePR1GnjYM9o8gUU/T4gsAePLIAjytQ9l0AseALPtlalI/vioOJe8PIm7iDAiiTdV9UrkPenRQwO
	1lo2e+Lmo0G7w8iod/fH11GdQ4tImC0oNlt2Cert8nXm2BU2xCUMXz0+vKEzQ3LMn97/uPipkj3
	Q==
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524520e0c.6.1797347905133;
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524501e0c.6.1797347904664;
        Tue, 15 Dec 2026 07:18:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Tue, 15 Dec 2026 16:18:18 +0100
Message-Id: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd9ORkIANEpqSmpRpYmBkaW5ilKQE1FRSlpmVWgA2Mjq2
 tBQCwx2flYAAAAA==
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1494;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=up9XBwQ4Ukkb0efqtM17Qqr+9mMpVrBfNQBmvIExXWQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+ucVtL9qq5vJ1WNHxs6xd6O4UkabBrYu7M
 8q2awScCTWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w5NlD/wJ4Jzn9CT6VVXCYUxrDQmeH5yjH/v+nBf/sgF1J9DSj/8QGHouwz7QJU9pcH2Ak8Y0N9r
 /M6sJ5UB6GXgYTjWmdKR1VfGa005wvTgYd63ePXAB4KjHS7xJACIyy7U6jhG987xTETb9AxekKz
 xkv6VlQzIGaVLwGnw0FJ8QYm4DPR3oSi9wAgXpIUbRhDYy8ygC1wj7J5xK9VxDf9sXlFz3icX+f
 lvqgRr6zBxa/3G7cTR2COd+kV7JYbHbFN3nguuveXfaQrXisCIx8mV7EuiIMjo7qLd4odkKqCaI
 C24uNH71fnLMIVBR+Xc8sIq/9lD9WzIyrPYDQPuPO8eytmbo/az7vd4Z+vK3zNHv5OOGRAr2iQN
 GU1gkW58RTxB9HUFGYuSI3zoKDisBELQC7Mib2kM+3S7/tIIYRMiLVi5TjEEXV3TbnaPzINjQgU
 sQqOZT7chwmnTmRdYdWXvGRBYdr4jLG/n8QKqTEqKLS9PQGzC7on+lIOdFG0qKPd/pY3Jl1Ys8C
 LiMsqygAUI2s9JFfQcPU85P1F4O4B9jSWbRk7bVJU9cPIAbZjbJV3J4HW+BUgBF+CNc1oL3e0F4
 w62YRqe2K15j8rZA/8Dppl8grbbZzgroisSukABDTkr1cLdn4w3uycXht5AQ++JkWG4l+G/4Yd3
 GOfr6ui7SaVhHwg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215a42 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: eJEofdmmGiUSgyY3P0ZqT5kDeNW2sfYz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX2ryGdza+lQcn
 7z4FvooHH6v0LBrlUjXmYVUwiqi5GvAuah8c5Tp+bbnt7P6b9DmfP/k0BQf0urvvAyAU1vIEOU9
 KZ3HbvINsq9zB20WLt0EuO+IU0aRZiY=
X-Proofpoint-ORIG-GUID: eJEofdmmGiUSgyY3P0ZqT5kDeNW2sfYz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5qPhRP5cfrYs
 HTSSbsIuqYF1PAY2j2lX/xj9cmX+Ak9imeux4ksZBCqysfaQBJUFvWnNvhbHeyaPbZVZYmr6mmj
 MWDIw94BlbTMiLLPFD26UEc9c7ojVhi+BFz8AuCP8bB+y3NPZ75bxrHOkwQGiq2YMnrLTDZIXmS
 8uFEWPhGzRKGZcUV/l2iBMQo/MpUHOh+62NCbKjTop0cezoY09JP2i8o5j327vTB/MO88+2Oebm
 LwsejDfhaX4GHXhKsk+H6KEvPmwM0bPD+pk0HMRilvXB98F19TkbhxUdJHl/FWT8gKf8Hryhl55
 yCXVPAUIKDJksPOlQh+JMeku4BwujBKxwE8eZhNfwkClBwKR6kUXDe5EOPrsFGP9NrACIdv1qKA
 9D1goTmbFogka7qL65KeM/PN3Lb2PHZjKRh7INru2F+I9+rgBnJcnZbdwws/uDXveQwHLGDwn57
 uhiwuwC3QfoqA6slsNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (4):
      dt-bindings: clock: qcom: document the Seca main Global Clock Controller
      clk: qcom: add the main Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |   58 +
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 +
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-seca.c                        | 1716 ++++++++++++++++++++
 drivers/clk/qcom/segcc-seca.c                      | 1005 ++++++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          |  138 ++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 +
 8 files changed, 3044 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


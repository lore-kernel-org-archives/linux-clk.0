Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341555;
	b=fxej1Q6t3vLKby1zA90Zanp74fWwnGhMkA0lZvUwGK9fwBp4awhPi4w2oJVETPsRRwex
	 FyDrBcv7iYyV2C6Hkw5NNjloGLGrW4PGus4GMH06/+ocDpgydmrwZr44bPA/uJK03KoPe
	 3bQYimBSmp6ZkniEMoyyYmw7KMbN8HJ7+z5ml8WH/8awwRDQPJ5C4ccElJNZK+ziU7WIY
	 b7sW9DhFFU50ljB6TkTEKvX6qNhMOzhL0MpXl4ny1fJ6YNn2gW5joKBVebJ9o45QCuIsc
	 bWBzMmFhRe5y/c+o7nnpiU9m2lVaVkyZm9zo5Hwv5QH+/7FtsJ+WadoKss5xufl4lGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
	b=XxcOQkDGuwEQXpx+CBfzAVbYhv0wl1++3HDXlM1qarMpA+ldZ+tF2MDa/+c/DLCds/UQ
	 mm1AATpk1/tM3bjGml6w8zhf0mLWEGajB56VSYCFEYcCvK+I0Cv7ryixy/dD2lSbfyGcr
	 TF2PoiMP9DYszcnB0+nqh5an2rgerjbYfQrJBWXdrJmzWOlipJ6/cULb14DFCThNwQrI8
	 j4L8R4RbEzklGFiw7whgEUw6OOmVooao85U5cTXUPvpn1F3YsfpEkQIF5TafPGdlSgF7W
	 kHNedm4TyEq2Mp+Q4VJtp6mPtM4H8bb0hDrQya0YZ1+K0yPeztwWPknga9BDjRZijfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGdYfNPb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=et0CID9x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCD9606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCD9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGdYfNPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=et0CID9x
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1W2Y866896
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1+62pNl3AFDLrrXJO2ZZwc
	CkTv3La8hkk1eyVZbL4vY=; b=eGdYfNPbuu4rkpcnrQdr23yV9U+c6paptv0jOQ
	qfnjmzdtiV2zGEQo3dCxJnxwgpb+hutGGppmsUjnjbpq0Hf3xfp6z0PjGK1Xxo9C
	GODQSkUxQViEO1t2N/SAvWEUbeWVM+9nOJ47kSqy1UfSV4RpLnH+ZUlKZbCuICI1
	crARQGsTDxNePfck0RPFzYMpHuGA5seiGjqFl0mt8Vj4KZ4gzrWcgkERiwFqI/Zn
	m6H5DIHoSVtX+OysOSOtJsxOHHsOH6KfW6HyFIHk541iDRIvaEsY5YhoTJbap0G0
	77VVckIvZ6yC3dKjbTPenLTAwB0xhfRTBFBJ26vUCx8xWHsA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1272829b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341553; x=1797946353; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
        b=et0CID9xPgrsE6QIPr/IJrHOgIK4VRrhcrVMCPsr7eMZwIFHS9tYADdWDYyvZN9P1w
         g0NYcwWzUc1MPoCYmnnRARHvRwTMdZnmikaZcppWrYU98LCZukXXZy1ypfc5YGr/mXYl
         D2NQCc5j58lCjFiWEurJlXyJ2X+lYRhrtSINjnejzHZqdA8iA6TbtWRjjObGd2+cHdE1
         CJTdceQmoeu5gq/bDn4Z8wWUPYmYlbB529WTMtR78KLGcbMEom16A7KnT5Mqcu2KQ5MA
         BRRBIEsOVNHmPnE/ebAAEfLmRrYB/ItV6zyWVtG/DDX/I6ppFAE82f3kud8fwBIDaIqI
         h59g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341553; x=1797946353;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
        b=G3ugY6h34DfYlmuZush5MPHTqsmi7uxnsgSR7S/7T5hTsKSo858lp0XYz5/G5fX/kt
         t6GK6Nxke8cpF8X/bTaAJOFrD7MnmSc/78LcIkagIVLlN+WbOMhZCIpzoytZ89670S/5
         19nps+nYoKcQAKQU0HLmH1Hf0yKfEquh65jZ1LMaweGS81/BjCJEw6onPgsTZnwfoyli
         TjdTLLcuGH5rl3X3iEFcLGTCyG88e2zBGIzJvLA4Ft79CB/XW/ADOYfMvk1fac+/F/zM
         TEjXnSxoU7rgugaMRniHDJR/Y5Antsb8ZU4LSo2rUO47z+CAaSVpnWxDwmg1eUas59P1
         /B9A==
X-Forwarded-Encrypted: i=1; AL+hErHsl9yXG3xV6XrlZlETt+IcTSQ5NjXE4v+web+p1MTmQlB/A7SSKzASv5J281LdrdLBeaL0WKe3L+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxmxTWJfyokjAhJT3Ksn9Ccj+mKiH+dvzjQZX8qlPVQJUmEQjv
	1TbKlIhrGGpRTl2kZlM/m9Cfp1XuYdu5NJE39D0sZ/peD6xu2TclKAx7eFLaaK82oBVhq9ae5rC
	di95TwmvUZH4s/XD70ec7t/di/mR/S7fbEUPDnXWWBFDmI+uJyRRTS+T19J6XxQ4=
X-Gm-Gg: AZFdTZfufLxzaGNckWiB8qc3eAHaP0LuNQYHaC21yVA8d379b6Lz4LehT6icwYnqqyd
	EfUf3LR/ntO9QBdwccm9j2cCq0Kk6blw6+tc8y434MtL/CsRnxI4NqLizrEKI2AyMA6ZgCVKCZp
	kbJg6JYWNhBwaoUKjyto/MBJcPa6YUYrFulh/V/aMiVrdCst8HgV3281nMwzs+UggXviXTuOCxe
	j4ISaH5RuBvzN5moy729UEnE/en4J2nnaY4nU+fL9VhD/x4M6DZVEgfeIWNEyW7MXERDTA6EVU0
	uW6RQZZYymOi+zrGyGc6ogABbObujL4nI4Y8CTchb331lQITt33YdO0XMxsPesq0O54DFKYIOtU
	s9ve9qbSAWNWWeI6qPPQ5DnbQMJR9OCoxSXSfgQ+CuXJEUjF10VA6LZ8iiDuk9mc5WUa9XrDkLg
	==
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8e9e9bf9a15mr8038089b3a.30.1797341553051;
        Tue, 15 Dec 2026 05:32:33 -0800 (PST)
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8e9e9bf9a15mr8038032b3a.30.1797341552343;
        Tue, 15 Dec 2026 05:32:32 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:31 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH v2 00/17] drm/msm: Support for Hawi & Maili GPU
Date: Tue, 15 Dec 2026 19:00:25 +0530
Message-Id: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPFAIWsC/22OQQ7CIBBFr9KwFsNQSsWV9zAuAKeWRFuFtmqa3
 l2oJhp1Q/LJvP/fSAJ6h4Gss5F4HFxwbRMDX2TE1ro5IHX7mAlnXLIVAK311dHDuaesMAJtZXM
 rLInnZ4+Vu81V290ze7z0sbF7fhKjA1Lbnk6uW2cN3jqaWoGDIAmoXehaf59VBpiJ1yp/rw5AG
 S0MWiX2pjJGbtoQlpdeH1PxMj7JZeYUz784FmVLpUGLkv1yyWHg710F5QfPEy9B5AqUldL84ad
 pegB/qvIAUAEAAA==
X-Change-ID: 20260811-hawi-gpu-05b4ecfc3c4c
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=4046;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6ItCMxs24Qeu1hvBTgouyqfFdc5p+I0FoKjpka8MIrI=;
 b=LhHc1cok51kDP8U/Dj3zHrxGWkKcfag6BLUmzIriYiOwFOFy78V0cXoENTC1Z/y3vWYoqSVIJ
 uxCqBu1MSnpDnbwIZqc55K+Bb44iIGn5KbYVJT0Dschj8UDQGrrYkXs
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4+tdyDU/2l6h
 3QIeyYjYKEnymQ1GojpWeQHgRsVxv04656qdaCSi3wFZawey478mXJ4PxQ/84/O85O0mdqtGjfL
 /jfai4/m9WPGSVkrZ4d9nFFz07JBWClLkgOxErGb0WcQot7SgpLTE7KtT6FtebwmPNI96AmeB+s
 k/j+109mL6mI3y59sqUgrTkNv+W/gwA0dM2vetsaeEEF/z3My7n9Arqmi45fUcbAiSH6FCQv4Aq
 gpS0aKIalLWA8GUkNdywdX2/KPi5CJ7otfsH/hKProJTbkoc8pRDl5GUPzwLGaPl5I5zSkhffTQ
 gYYwkbAoi3c8aRBkf9+/a6gcZfAvBnPF0RGy7inf4vO83yADryXkbG2fSX9lxTok0j3smjiDZUW
 5YIAdzSil957R0dWL9NUxUgS4N3YOKI7aXkbBGGgoIkUXplWoLKROdfXAaGGNQksE4yOrb2KN38
 hJe5kuYysRdPBs5k+1A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214171 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wI_w4vvK_Hr1TrU8kOAA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzw7qmLLiunqD
 5dCoa00mYDsTi2QO4M96QEqveOxdj38LyzhmQtRQA4+sYHqk2Hup3tGeBCyfdn9uOldGmXgjIOQ
 7gpDONyDC0QzvBDB8PCUp5OSF5ejdc0=
X-Proofpoint-ORIG-GUID: 6N6Z4rCgi13qCuvtz3f0IEZlHcVUZmZt
X-Proofpoint-GUID: 6N6Z4rCgi13qCuvtz3f0IEZlHcVUZmZt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

Adreno 850 is the next generation of A8x GPU present in Hawi SoC. It shares
the ADRENO_8XX_GEN2 family and slice architecture with A840, but has many
architectural improvements. There is a new block Matrix core (MALU) which
helps to accelerate certain compute workloads. Also, there is a new Bx rail
that powes a part of the GPU IP. GMU is now powered by a dedicated GDSC
powered by MxG rail.

Maili GPU (Adreno 845) is very similar to A850, except that it doesn't
have the MALU block.

Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/45384
GPU firmwares necessary to boot the MTP boards are available in linux-firmware.

Rev v2 introduces support for MALU GDSC for the completeness of DT
description of A850 GPU. It is not yet wired in the driver since MALU
support is not present currently.

The GPU and GMU driver/dt-binding patches are for Rob to pickup and the
remaining patches are for Bjorn.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Changes in v2:
- Rebase onto next-20261214
- Drop integrated drm-msm and UBWC patches
- Rename the GMU power domain from "gmu_mx" to "mxg"
- Update acd values in DT as per the latest recommendations
- Correct the A850 GMU compatible to qcom,adreno-gmu-850.1
- Keep the existing GMU clock order (ahb first), use minItems to constrain
  the MXG/MALU power domains and restrict the power domains to cx and gx
  for all other GMU variants (Krzysztof)
- Replace the "memnoc" GMU clock with "smmu_vote" as per the latest HW
  recommendation, in both Hawi DT and bindings doc
- Few fixes for Hawi devcoredump crash, GBX RPMH table error handling and
  clarify dependency-vote variable names
- Support for CLX feature
- Include new patches for thermal cooling support
- Include new patches for MALU GDSC support. Update GMU DT binding doc and Hawi DT
- Collect trailers
- Link to v1: https://lore.kernel.org/r/20260923-hawi-gpu-v1-0-0c3c79a1a470@oss.qualcomm.com

---
Akhil P Oommen (9):
      drm/msm/a8xx: Fix crash with devcoredump on Hawi
      drm/msm/a6xx: Reject malformed GBX RPMH tables
      drm/msm/a6xx: Clarify RPMH dependency vote variable names
      drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
      drm/msm/a8xx: Enable CLX feature on A850
      drm/msm/a8xx: Enable CLX feature on A845
      dt-bindings: display/msm: Document A850 GPU and GMU
      arm64: dts: qcom: hawi: Add GPU support
      arm64: dts: qcom: hawi-mtp: Enable GPU

Bhaskar Reddy Valluru (3):
      dt-bindings: display/msm: Document A845 GPU and GMU
      arm64: dts: qcom: maili: Add GPU support
      arm64: dts: qcom: maili-mtp: Enable GPU

Haritha S K (2):
      arm64: dts: qcom: hawi: Add GPU cooling
      arm64: dts: qcom: maili: Add GPU cooling

Taniya Das (3):
      dt-bindings: clock: qcom: Update Hawi GXCLKCTL compatible
      clk: qcom: Add Hawi GXCLKCTL support
      arm64: dts: qcom: hawi: Drop invalid GXCLKCTL fallback

 .../bindings/clock/qcom,kaanapali-gxclkctl.yaml    |   5 +-
 .../devicetree/bindings/display/msm/gmu.yaml       |  91 ++++
 .../devicetree/bindings/display/msm/gpu.yaml       |   4 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |   8 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 | 506 ++++++++++++++++++++-
 arch/arm64/boot/dts/qcom/maili-mtp.dts             |   8 +
 arch/arm64/boot/dts/qcom/maili.dtsi                | 475 +++++++++++++++++++
 drivers/clk/qcom/gxclkctl-kaanapali.c              |  47 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  64 +--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h              |   2 +-
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c          | 173 +++++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h   |   4 +-
 .../dt-bindings/clock/qcom,kaanapali-gxclkctl.h    |   1 +
 13 files changed, 1345 insertions(+), 43 deletions(-)
---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20260811-hawi-gpu-05b4ecfc3c4c

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>


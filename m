Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589784;
	b=dLW/g4zU/x0M37M+wsdHfakP99zzmiTabmSwhCnHCN2FzU1SXjyxlPrJVFe1AWn4w3lv
	 P7GgPT5bHAO+cGJHb6b/JbA5KKKdj1ZIkxcGICKyWjT7Ck6/487bGNe7urXqBGFgPsLM3
	 3ekNiNAsopczyyEG8KJB6qdlRYAOZxl2+Js0TbP65h/TkvdQ8bBYu2/2JG9zSM6MUycL9
	 ORftmz3e2ZLw/F9wBTkRBxQSir99msznyFRkzr1nn7KYIWqO+KonKfpBs6UNE/2+lsKmW
	 HRMkxsxO9krC1/3EZakO0B0NREdw57ljY7qYYmejEfX89rsnT0ZQVwb1914tDh9pMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
	b=k2JNW+rysb8H1DuFbTAiAkmQ8A+/J3QJwjM+WTlLreRPROap/Gvvf9iBatgQthOROhYy
	 kT068SiWIvUNRTmI4M3H0PiwxhmvFdQaB7bSv49ucLUz0g5Vy/QGRh96m+IXR66MYcyKs
	 3hY0FDvrNMTTGNDmoejThPj+Lcu+5gqUIe9LkG4Dom9+nXjK69EXuY/DnK9FAxBQTGdGE
	 G88L3V/Qx8CpBXATqht/sK5Q6gRZHbZjzYv+VzxF1nLZfYT5aEhZa5OPk3CmKWR8PyaUI
	 X3Ecr3tyOg2alrYXPQEWuTD+Zw6r7+PVHvHQMwmZVSRTPgrGTiX9GFn5JwHubJ1NN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Maf0a2+N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F94606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F94606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Maf0a2+N
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Er1844725
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ceNNHscxmbRaITAO7iB+3b
	WGYPkXGp5qiQKck9Pq1s8=; b=nI5Hq325flcpMh1NJbl4rVb9pcrK/i6QirIArF
	ELKNeLejn21MNvx3rYr64CCJlxy8Fam9aNYCumjE8ljBtpFE/W72P/w5o/LSRV2C
	4ZW1wTqMJXLbUzJyNEsiUw8vlPGORDaq+GFk8HwlAOyDaeIvxEJwe8XsBRgOjZYP
	IEKg400REQunN83CR8yLh6NcCogUx7G5j778RTGZ5kDQXe/o+uNn+aI8ZjGvT1lT
	VLY27FglBhZTrJCyG/epB7UU3H+xDBtJoO48sb925qvzKm32vnXzzJ3z7S3Y6Kqh
	z4fFDsAP6lMzsby68cT3Qv5XKBEDJJrrWvSdPpxUuF2SZHYw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1135-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso298559285a.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589781; x=1798194581; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=Maf0a2+NBoaLGVV9SvfEEyBDo5QRfYFqbBj+QZoCbQLkYYZ5GW3SKO+cIAZqzw0OIP
         mnxH4G0YUQpdU86ol+WzYp6AuvSY7EXX6hcvTwBDdmQ/B2xvv/qwuygux+HhEG/zY+sv
         7CGKBlDhFjrivq+e/M+CI8Crp2FPSm46fgMyG8/AX/fDwHUGRNvOjntEAv8G+qioO5Hh
         F9S+bglMTg9aOCauWXdNNSnBpCYx4vjNz2Cy/LPNVhDxSWTEmLVDQBcR+A3PK8GEnsgE
         sbkVyzZtXi3sw6XGb/tPbzxmUJdlRjQe/09XgY0IkmgoTpvHPNHw9tWHVf9iQytl3xIc
         HvNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589781; x=1798194581;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=2S4yHoJXbHW9IglceEY667pSUFG7X9knpAC/5FD5MlOYDlL3+keXwkvdCP9pQyTfYQ
         NhsUeM6uu0/3O3iTKj8eXB4UTTcl2LCcwl8bMyhmIqcz/CT5xwE73jipXB0NI/jyFLfZ
         h3TLwyOqwWxYibfggKWkCy5J2436MifcTQAHi9XrGE/HXwVzWJiHSqfOgmi4vKnO3u8K
         eng6Ms7hmC0kPeIb+FPVF0/4KuvHpR27AOhQBMnkrOfd94/YFyyiIhQxzbIK6qisD3l+
         4nQ+fjHKJIZHP90E3OAtXgwl8uE/89iDZxsraOZ8+NrY7h7UOjKnodq805BPiR6ptVTo
         GZew==
X-Forwarded-Encrypted: i=1; AL+hErFLQk/izceijtshJa3QhHAXQJNkUw4/5UT59j5wAI/M4zZoa0iFkkwRdu6NheWRoia4VRXRxWqDYL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw2xuI1trh2DWwVWaTD2P72lulx/UjL+uY+aGgTqdslEXdWNo5
	z4akD+7/mq3T/LL/0utTadMYL+RT1+8HPkxlUHAUuT0ABCrPOiL1CgdAWd9QPGyneifzgbvb9zc
	U3synQz/z24Y20/s8iz0mo2xQn2tmrbNxBrqCdKJWe/7UXE0jI7PImoIcE6G4NR0=
X-Gm-Gg: AZFdTZdwBtMFqibCoVp0Cb0Ms+T8HZ8iWtPGxp5oZ9VLKNnfMqwbedfVvf4wJOprbT7
	pSfBiKSI6v2OmNtNV0zs+zZel/XDVwRc8BemLBPFdGcaYJ1/i7MBf6GJ7fSEtggcz0nsJcNg5Kw
	ZnC4y2BbJdnjxtV4iuE7HrYvcWrUAWyXD54oRbAmxmTT/H6l7F5p8jUKgOZVIhtmQ1Xzm/LHUkW
	mgP5ZQzIYM93tvkpX7kR08omDaosUB3BOYs4Hjm4MPIcV8H/jF1xFuuokQXixPszb9m2YQ61zfV
	q3JflqRONKeHfPsF+v95pXQlQQQhXyYWP68MSNRo5B/wUqTw+kocYApwAjFdSYp+gEuNPVPi51t
	n3GtsSnKVe0wZrfWe9nZnNCy6TpG814/8AXU1CQCUk4a1UBvHj4T6tIX1BZRTT1nEIms4HXCW2P
	TCwpzJujUZ8aXIvnrOYQ1FP4TcbwHO692PHALFMsI0MCktKYjOGuupPJo7e3jIjwnPkzgtZAtJW
	w==
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759374385a.78.1797589781575;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759371985a.78.1797589781133;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/3] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Fri, 18 Dec 2026 11:29:34 +0100
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4LJWsC/4WNwQ6CMBBEf4Xs2SXtCkg8+R+GQ7Mu0kSodLHRE
 P7dyg94meTNZGZWUIleFM7FClGSVx+mDHQogAc33QX9LTOQocaSrVGFHS6skRl7/8bJjYIswm1
 fiSGqIFefUXK2z167zIPXJcTP/pLsz/0zmCwadGRNI7Xtj6f2ElTL+eUeHMaxzALdtm1foErRn
 78AAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1745;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6/f/Fcs6W9mkwEkv0IVMkhRjfWZHdmKqhwqas62qNlY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsRgbCU732SkklkHDagGwfvobo/670MKFSrw
 bp30ZWn/cmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6HoD/0akh4sZHoce6kGCLzBC1V3Q9EOT7k0d6N1+d/OHgefuPSiBKxhVwqO4HxpMxNg7Pz4PGo
 Q1/IaKFSNoYVeCjBf+MLOlPQ1jAGQwdYN9iC5BZO3/CfoH/I+bJbC3yDCEzK3Li2csg+aWYgfz+
 aFs8vosZdvOvaKltWcuL5k6Os9Gi/pkfmSLTdRPUwUSO+QJ7B3v4wfj1g7y9aGDApsDp0Zj+/vb
 lNK05Nqz0mxEe4oFHb3ugIpRVssxMdbAKwE8nP83w0pUMSDDTFcJTa729w75xVdL4p5bArwKcqF
 ApoQi4HtIJmLq5yk5IWzb5qO10t6B4GZaKGNtS3Gh6YwtAVfR/xtNohtWCynd5GlLAPu5qlnrxo
 4Xj82s/2UTlLqP0aOp9qYPkPV+qaPioxNzbQIT8SJJCbe7A+C3xCdOWXEHPGSJHpQCGJwyB3gX5
 QzGmYJFmWNsYmYpH8MsOIB4RV40lRgUQi4znAumkFRpR4vFB3n9ljrIWg7KrKzE6iJJiyC43IXy
 NOBolNopDSUV+RhQv13ndR8U2/6Cuh5ilpeJWf3j4xwhE7pQ37jBv8mxr4OmMzAe8+pK5BTiMwq
 xI2fhlU7yhU8KTLeCJiIzTtnR8N/yhwwzaFIBnkPaNynaiHFe4BH+A5Ibu7sD5+o6UDHDVjdvQj
 5TUuPswNSuQ3rKw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: G2VY-oVEwzFaW8YgUmd0vNnOhQRH6gPZ
X-Proofpoint-ORIG-GUID: G2VY-oVEwzFaW8YgUmd0vNnOhQRH6gPZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXwktYBhawXXqJ
 Mug07RhbQWFrTXhHlggEmqinoBC3Sc9Z4+lZs5x96PwKbovWkOMoRf617U7OP7zPZP/gaAnEtOx
 8meV8O+WzlHnyVVkBuDE1IDM263Y/frDFH5T9thtL9K8KVwkRWyuZrPd4XVuBeC29YME4zpDMUs
 WbDYpfTnohie7/T8SWpE+giHBKjagHb9Yd/Bw6Xm2xNOkw/bibIFhqs1cDX2fDNAVWz2RL6hneZ
 RTYFHdnvRvplmsHirA6YDBS6gK1xWfBhIIpoC0habIdreJ22qkwvt2hxVT1+FH61i63Di3JcJRr
 TEOVzkpxBt6FccAtx6tJ7wfXeNIM/s0AQDQYJnTxxvDPSElkrdryLCOoSO2BLaGl2ZO9mqrPtyT
 cotZVtEbpKm5DX66UOcPp2XvVHZkoVi/NHHQsAflkn1whk7j7vgM+QkYe1lFutQcLKtziGNEP3P
 5NV4BN6iCW/haYdDQDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5bcJ8YKaS3Ns
 rqZBGZ331HgfS9lzz8XkukLQnGA1M3O/+f/QHEVI6AoHlT32+evu/LK6wuetJHEMLchRhBP1Y3E
 qpuQVKH2AcPhtVmZIrSmtBd9I5Y1zNs=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250b16 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=w1aiNCXcH8E5iN5nEnsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

Seca too has that syscon so in order to avoid confusion and inconsistent
naming, rename the TCSR clock controller on Seca to "qcom,seca-tcsrcc"
and add the syscon compatible: "qcom,seca-tcsr".

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. Patches 1 and 2 *must* go into v7.5 while
patch 3 is v7.6 material.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Fold the MFD patch adding the TCSR syscon compatible into the series
  as requested by Krzysztof
- Rework the commit messages and cover letter
- Link to v1: https://patch.msgid.link/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com

---
Bartosz Golaszewski (3):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc
      dt-bindings: mfd: qcom,tcsr: document the Seca TCSR

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml                | 1 +
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


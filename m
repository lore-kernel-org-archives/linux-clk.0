Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726495;
	b=tnq1fKJm/5Jb+TyW9IwvyTEcfXDPs/zOpRt78IM5ydEnI8l1y6WSEYCBwpddQ18fYVF2
	 L/Y+NVK/gk+RZH6gagAmtugDgPFDCRpzeM2YvXzIg6ITwSBuDKE34VbyMFS9jnnpcSWjx
	 TZk6RmoqI/dK/+EaH1uP5xFhWzHUnbk7siGBZaMbdy3M/VlVDgI8p7WD4n4vSMIhqn4T6
	 0XlyvBbNLyaKCvVCMQ2Ezhl/DyfTctKs7Dv0KvpQ92mqyd3EZo4MU5Qgo+Q8kQWGiek+r
	 b0r6Ao3HbWCdAZeSHRWnT/0BMEA1txiunF/Hur/HCykRn91mPf60ylxgYqku5ly4/KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
	b=Gv5MKVJNIH7pqiasINvnRgHLCiNZJJj4MvsljdT0Q1PKU0u29LrpJSXtv/RgnlWS8wBo
	 r9CXr7kEmNTchl6wGx3v4+/2KSbBPeIQGlZcFFGbNY8FOOBGxJ4+++axyHpOqyY1Tl1jX
	 ZSJo7talNcdawa97Yu1AZnVjzoHCeZFEq65uHODu9m/jEteD8INN2XJLYg34fSfvHhWtX
	 j0ghYmWLSwc+dK/QW9Iczas0N43hSl++Xe7+fb0eG9q/HahqjHm+LPn/7p6ZOlbAyn9sa
	 m+Rm7BfizVACcRyqIGrGYGqpkrpk9fAIDVs4j7rKZL8SNi+lIBRLuCiLocFHf+i7Yuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4696F606A33A
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 10:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4696F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85owod956424
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=; b=Y6CoHIf0Ed+XZx8h
	5a+kvYQ/e7Ntvr4g18P5pLCx7a+oF8/elxvisrBmaalX0npa2Ecb0HYum7vfUda7
	1uX6aTOcfBz8GDh+4I3+q663Sl78jS0OKM9FNcGtNqIpuIAi2UtA5GYmhTil4Ssw
	30rWIYu9FGvLr/HQ4aX5mHcVdeQ6bNS+tz81zJ60il/SoJEc0PEBQ89/tBW0luZG
	p5fWSiAwU55X1mgTmdd9sss+f9m87GWG8qrShsYEY3YNdH10UEcHfJmKwk8xMTob
	1E8doYvgirJxYtxNPs3JlwJsOyA9Iz/1Lsmtkrwphe7wY52VEpSmVcWtc1tdaXNZ
	gPkB+Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctq9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 10:41:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1559119b3a.2
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 02:41:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726493; cv=none;
        d=google.com; s=arc-20260327;
        b=DykDLRla/xnl+4O2aUSUggyUGZ4YaF00sUQtXe5LATqg7nZ6HJWLIKBBQ/PAWzIVbM
         f1bKWjTpmdHyAlA00hoYekHhxFzuvtDb02SXJ0vVsqEuPnDD8eOU8JKCfziSoZ9Fglz6
         p6Q/qPJqCDXDnOAXvpZRhj6mpANv+kID2x0V9ExDd9EBL4WntNp5dc60xqoiYTwGiyxu
         nzdnMMMJ3UprScHbheziXuth7Qizg3y59JNQtriWX6GEhAddK5up3gMHU9ejhbVuLc6a
         iuddDn5V3b0ortLiBmn6z1TSt5lJ1PNIsK5302lRGjxgS/WKPfPUf/dge0OQ5cJwlCHO
         bC0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        fh=ZVGMmvd6vglP1xFd6ocHOqCU8TfhtK9N0ARsR7qaCiI=;
        b=WovaulwXHnQmY1ySw6X6W+2De2IK08hBsvSdYL7JoOogSpL4pqHv99MWfLidx969zl
         ELknIgm6pErPhjqTINtLFMEXshwrrly9/U2oY3jdGBKsDFApdapdCpqdun4if5+3kU2L
         JUgqiS+3G6VMva75ytjPLBGGd7ykqd2NyTDeRuCcxto/+qjCG/z7s3dB1IWmnh/XN2OA
         q8MGCAn2cFaMQmKRUIfXU6MsbzrMRWcJyXJo/Mcr+GTuidV982oCVp9fqHWhwBSGC8A9
         w2yLIYZz+uSdAz4N3dmTfHp58OMvPqz2saLW4v40k3WAa2PGdJ5K02y5X/Y7pvDP0rTh
         VStg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726493; x=1797331293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=kgHjOJvDwJ0ncK3xWi18ranVJpmZ+fj5KxpL2tGoYoWT8nD6ZWhIARuU5AvlRK4rtk
         NowrF3F7PWum+Mb/zB5eNfUFg8Wc9dlp2LchaJCBnCKJknNI/q/MFcrOV1VWIFj0CN5k
         hO5VNhf1ekbpyWjT0L2Z8NMiiZbiy+HbaQpwDhZ2IEuocInq9Id2hNYHq84e3eYYYmIX
         UR9ptSSPPAXdjlYVUdAHZQJh278MsD23ZCGAHE3vJcZ80BOFygfgJBIdr8tVxgSor/5B
         JDvSk+O6/SOAzHs1twu1fSX8mrNzhiOsFJnc9q44fC+o8qUPXJonKzhwJbKCaHQ+hHft
         c1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726493; x=1797331293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=S+4sCSVZsSsa05zZSZkrjud0BWozB/Uink4DxQMpcwQS8fUi0moi95h0vXNFUqqBwB
         7wDripSvjFTY9aAlBh4oYNaiIZsd7e/i8IWxdjaZ6ivtsbYfZgUPHcIiDb1VglW9og90
         IZqk2m1MWGMycmS1flh4wHLND6lm+tjpy+Qd/6mp9W67pSkrql/IMO8VQnh4wKu+ywL/
         FrwcOrAeQSmUNfw1qP19zaov7teiQfojkk0iOW0Y53zma0g3kEw6RmCrdJc3sExRKC1R
         GgChKF5yplUJYV+CxhenJk9Y25BzT1U+9Py/MTe4hMpfB+a++VzuspXH7H0+2GQC4ZFG
         o8/A==
X-Forwarded-Encrypted: i=1; AL+hErEYzvHBV4bKG1OabZFfX3vPOldH33HwSUEvlD+KCzqI5yrw2EYS4E73TM0zHc4X87WJ4DHngdiU9A4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ppAwCXR9cc4I3fr1WBbOggadw8L8vCmQw2WFBzdPiBTeUZ2i5
	N2SizO16l2FiYdlKVQ4lgsIu07OHQZuhel3aP7vR1p3edd3LYtFnWU5PoVGFNE1QyBHV3CpQUvv
	fU9rQtxxz+5CzlhRfl06lLhZ3XYLYxzbBBYANndUjwVx/t1KKFbb6p7tzTp5fc/NSBrX9Qp34wO
	CrLnKW9P06XrRBFb5BT5SN9gSS0+9XvBZvSynnjg==
X-Gm-Gg: AZFdTZev7AeTdWasxyHWE55ypPXJbXHQweElr3+i/I7XJe0KovXmvJpZ8KXOiJOeCYg
	ZKNqzdJgdfQRc8R1VTOsBPQXCHa6upHURuF+UpiWBDyWH3nsUQeeWEDi/jX79c8DJy/Z2icZpuq
	2Z1dxYnDlnU6Ir6frXmQynSDCzofNZTj/NFm6O5cj3u3A9DwMyComupkq0Mg==
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10937217b3a.34.1796726493076;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10937195b3a.34.1796726492611; Tue, 08 Dec 2026
 02:41:32 -0800 (PST)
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
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:20 +0100
X-Gm-Features: Aa3M54pQAt_n3YY7P1P0gBdxHXv-L32CJ73Y6aoQ8hsrD-VY7earZpXagLAQBmc
Message-ID: <CAPx+jO9FfkW=2nVh-gAyAQ-PrVZWGg3vhU8eGFGomLoWgMS8pA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=rPNMpdDBTCUBxUi8fCkA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: Cq5snK0tWMx-S0CLjrVM1XXp01uZnfWy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX3w8y9+AkSUUE
 4phnaSdt7LAgRebaA37DCBtG/XlZAXv/UQzVkesGi12edQkDOYDrLzBXdV+XQjfXFCDkeVyzrTM
 frQLnrOXosz7SXRMFiiQQfkc1jePyjWRtfZs9TirMsgJCDNdV3YmhTQCPQwrvBeedL0S0Za31pL
 muyq2hlh+0MIT12ylDwWXcPD/UTJx8aY3bJJwjcS/2Ooe+aqUMPou/x+YR9s66qS2/o7Cgkpgtd
 qqEw5OhC65WmvFRowdIRMrq7GK38KrmLPNQYvYYCqupFrm18Pbu5OsLfZuMfzRvOfAvr1zqK66H
 AkWf2GYoC1PAM0FSGQ8zy8fQ3HoZi9g0MEuU35iQJQXgvN3Ix0PWZgikEzSb3OWsOh7xnpdu6ey
 XkDvjBPKZRMljIc5Ti4ffIImLwCjPnK7XrShlaZU6FCNYd0yaCPYxB6q07BlLHeO2uDGpSvJl5f
 jMdr1pKO/aOJ5sy67ig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXzrGN5jUBhGWh
 Nj68MSTaf0kBBK8DMO9tC2b6jN8uMr28jXIzKmp9nW54pc89S8IyHEaQTMphINH5v/b4vCdQPnz
 0aK5rNr5fk9PW9Gu4c3UDQaSiuQ18SE=
X-Proofpoint-GUID: Cq5snK0tWMx-S0CLjrVM1XXp01uZnfWy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,
> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
>
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28e=
f4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, =
pm_message_t msg)
>                 for (i =3D 0; i < qcom->num_ports; i++)
>                         qcom->ports[i].usb2_speed =3D dwc3_qcom_read_usb2=
_speed(qcom, i);
>                 dwc3_qcom_enable_interrupts(qcom);
> +               dev_pm_genpd_set_hwmode(qcom->dev, true);
>         }
>
>         qcom->is_suspended =3D true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>         if (!qcom->is_suspended)
>                 return 0;
>
> +       dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>         if (dwc3_qcom_is_host(qcom) && wakeup)
>                 dwc3_qcom_disable_interrupts(qcom);
>
>
> --
> 2.56.1
>

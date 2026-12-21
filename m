Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862479;
	b=IzzgMTW9aUtWS/PN/FEUrYev28IEz56Xr9zPHVZi0LdFBidvAjnTVQWZWDwr7M5Xq1vM
	 rD4ua6nYVVtpnzwWL4jXWatanB0DdohZIQO6iUhYU9jMN7f79N+fPktXPGxcM9Hdi1Hl0
	 znVrJvPoykzsHynIuO69eGLGfMqheTLIKSKp8HxVPF8+N0FPyEo25fQWZrAsRxIqaWDW3
	 1Gpv4lQ4BvpoYkpjqSrP6DHkU5KPVdHwvjL7vkUXpwfPkgXdvGIhuvBB16R2vQeV6q7N7
	 5tXQzu3/J71MjCfbzUxVRw4BxGHAZ00HJpJUeMbN5v651Nk4P5zb3K1eo5TZC9rjMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
	b=uNktEmBGAxambUIF9Tj/bKmrK1UMvlz3H6G7M6NffMGVUIqYFTjL+vlaW50sUD9TMJv+
	 bIIcgFfTHFTYBHQ+LElF9PGe/hQWwH6a/8VCcqYQkaBeMiUUi9r8re+iBVL5eK06Gdher
	 XIvxTCFU29ep82/6INDDT4bbhtrC7VOSGgbgN+wSEbf0A3MtiqYIrla8s7iebVquyXo+I
	 eagPvF9iFSFcsOlHagYfGXCUf2EbO65XSttn+mczM9y3qcA2VTanwA/4QLuBA9nsReKXU
	 xxSFpjZV3uQHD6IdG8BRAyR+erHBtNokAXmBE/SKoPWZenoD+T5SDMKuRgIQiKNUhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0+uFRpbv;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E96F606A33F
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 14:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E96F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0+uFRpbv
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so5514526a12.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797862476; x=1798467276; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
        b=0+uFRpbvVbGVZbGypZIo6ObpTXXkSsrHR+t33oKm/K29tHMKsO46sEM3vmDHHw2Uh2
         kbqstYxDywLIHKD/pkiYMjqCevjy3qpGFuFsaYnygkzUpdvNMvBCz0J3IPdAKWlm4UJ8
         ZbJp2wBYoBRj4eYE9ppYu+yK/iVmQzkiACnzYMmQwTGo0v8s9wQ+Xp5kmWugN+ykXuE6
         ggS0bVpq5HU6DN6B1xRKk6O2Du2f775oRQzMPgMszrLK8HTJddn87r5jILnAV472uK+/
         JtuhnUdw4h0p9Ic3h5zSvPIB7WLit+E0iyeZOs6ZHn1MW69ypugslVwqAmfeVWISDs6E
         l7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862476; x=1798467276;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmrej1B6j2wcxQrKUcI2ubvwYeSdByr47udJoPnQvG8=;
        b=XqeaRGJKKWa/fC6u1KeWTtYr5aeRmv1IZEwXNqzs//0YwBw3bHSz4YmFT1QpA0i/Mz
         cGl3kdm9nyYxfmCJFyozU59Tg0WARYk1q0BfRN7rKLd80bIow1Qy2jgdmtdnWPUImgp+
         Gw2mjUtO++zX1WjBbkYWP4F/Iy1P7wFSvtjpPddzeD8PybXwSMceqezH3xJOf1STqb5v
         +Nqek4BMoolMEkQNgbFfgb1IOafst2fPrYIUK6LWC0noWq0YayYqZbT4Qvio554jp9CR
         WqBTHMDCF0J3ki+E0rsQuX3gxA16LxmR+r+81bu3iv47H9mDIEbi89PFzskyKj504+GG
         e3Aw==
X-Forwarded-Encrypted: i=1; AL+hErE2XbdozGa6mDgPDg4/hrW4cd6IxHXnPO9rSs0TE96ELCqkm9CDObk/+mldbrkY2vDadYLtu1GTEEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTe6IPG5dm9BV+RUo9+K52x5UlFbmYFCojGkzHOWycuP7V7Wsp
	L8zt/FLAiEr2wWCNGw+mIqU8H5CWrn2VPw07omHs/NCB8OFgWqbsghzPcPupBCjnmo2yl3CsBJk
	H2MSidu4=
X-Gm-Gg: AZFdTZdYR+pGxVF1WO7RcwxuzVvOAQZTR6//WlVpR8KcqUU726ecdTTfAJ5oW4LFYb4
	Pt1mEeBtqr2kIf1Zbjx6a+3QJ88ltdWuyLzlWuP9gSQWpHnaFen6+5XSLysMYyjla/2rqRRdew1
	jiF1VFQz+MHjhmNQtiH6xvs6YjCcoK2d1wsZOz4tb39fLkqEJF7+HNxBCtkshgjnD0qaVWqPFSk
	tAU0Ij+qhGV/hde3k4EkR+D+KFYSVuMGCmt2eUEx7zMxCwDB+rmDwk9qvIRjWELpX0MLoSXk4N+
	XaqKMgQcZoyAeBr6Vn2Q2Og+/WrqlKOwHyPMOd98xspiKcPOMCcxavhmeifQSpMUvn22O6lV0DS
	dtVkOlr0BJfDzk5Tx1ZX/tUy/TID0lTonP6Dy+kDA5JG87oVvr7hCfghDpKIR1DnkE8rupQdbdU
	9ocRdgo7BIrcK5+rn08NZg7FL6LWgxgm6KeyGb5szwrZQHUAX0Z8qohJtddFfv096c+BmyV2kta
	i+N1OZnjWhd1ABXl9FNN+9MJTa3uP1CyMdGo4pJraO7T4RsfunIIIvVOwTk53U1ydi8Ao0QSJ5n
	kHlDTyAUmwE5QvJkkMaIPHbuJq78Oa2xzWzLxdxjDvBXASoDVJdScECEX2jSa+VDdipcpOueaEC
	b8OgslbPmlytKhWecYWA=
X-Received: by 2002:a05:6402:2b87:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d0340d31a9mr2277090a12.17.1797862476421;
        Mon, 21 Dec 2026 06:14:36 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf2c8c99c9sm1373724a12.23.2026.12.21.06.14.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:14:35 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:14:35 +0100
Message-Id: <DNQH23071OLY.3UWZRCTPI0E3X@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Jagadeesh Kona"
 <jagadeesh.kona@oss.qualcomm.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
Cc: "Ajit Pandey" <ajit.pandey@oss.qualcomm.com>, "Imran Shaik"
 <imran.shaik@oss.qualcomm.com>, "Taniya Das" <taniya.das@oss.qualcomm.com>,
 <linux-arm-msm@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
From: "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com> <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>
In-Reply-To: <989960fc-1493-424c-b2e5-4fc7d94b0e76@oss.qualcomm.com>

On Mon Dec 21, 2026 at 2:34 PM CET, Konrad Dybcio wrote:
> On 12/18/26 11:51 AM, Jagadeesh Kona wrote:
>> If MMNoC collapses while the camera titan top GDSC is still enabled,
>> MMNoC can get stuck, causing subsequent bandwidth requests also to
>> fail. Fix this by explicitly voting for MMNoC bandwidth while the
>> camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650=
=20
>> and nord platforms.
>>=20
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
>> Jagadeesh Kona (8):
>>       clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top =
GDSC
>>       clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDS=
C
>>       clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDS=
C
>>       clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
>>       arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
>>       arm64: dts: qcom: nord: Add MMNoC interconnects to camcc
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Please chase down all platforms where this applies, I'm sure
> these aren't the only ones

As a small data point, sm6350 needs this. I plan to upstream this soon
(pending validation of if we can trim down the interconnect path, we
probably don't need all the way to SLAVE_EBI_CH0).

Regards
Luca

[    0.552333] ------------[ cut here ]------------
[    0.552419] titan_top_gdsc status stuck at 'off'
[    0.552459] WARNING: drivers/clk/qcom/gdsc.c:192 at gdsc_toggle_logic+0x=
18c/0x1b0, CPU#6: kworker/u32:2/70
[    0.552595] Modules linked in:
[    0.552639] CPU: 6 UID: 0 PID: 70 Comm: kworker/u32:2 Not tainted 7.4.0-=
rc7-00093-gb22923ee0fa0 #170 PREEMPT(lazy)
[    0.552718] Hardware name: Fairphone 4 (DT)
[    0.552755] Workqueue: events_unbound deferred_probe_work_func
[    0.552820] pstate: 60400005 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=
=3D--)
[    0.552876] pc : gdsc_toggle_logic+0x18c/0x1b0
[    0.552926] lr : gdsc_toggle_logic+0x18c/0x1b0
[    0.552972] sp : ffff80008083b930
[    0.553002] x29: ffff80008083b930 x28: 0000000000000000 x27: 00000000000=
00000
[    0.553069] x26: 0000000000000000 x25: 0000000000000000 x24: ffff000080b=
a8810
[    0.553132] x23: ffffaf49daa622d8 x22: 0000000000000000 x21: 00000000000=
00001
[    0.553192] x20: 0000000000000001 x19: ffffaf49daa61ec0 x18: fffffffffff=
e67e8
[    0.553253] x17: 000000040044ffff x16: 045000f2b5503510 x15: fffffffffff=
e67b8
[    0.553316] x14: 0000000000000000 x13: 6f27207461206b63 x12: 75747320737=
57461
[    0.553378] x11: ffffaf49da964008 x10: 000000000000015f x9 : ffffaf49da9=
64008
[    0.553440] x8 : 3fffffffffffefff x7 : ffffaf49da9bc008 x6 : 00000000000=
0041d
[    0.553502] x5 : 0000000000000160 x4 : 000000000000015f x3 : ffffaf49da9=
63f08
[    0.553563] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff0000809=
fec80
[    0.553626] Call trace:
[    0.553653]  gdsc_toggle_logic+0x18c/0x1b0 (P)
[    0.553707]  gdsc_enable+0x64/0x288
[    0.553753]  _genpd_power_on+0x98/0x154
[    0.553801]  genpd_power_on+0x1e4/0x3c0
[    0.553851]  __genpd_dev_pm_attach+0x13c/0x2a0
[    0.553893]  genpd_dev_pm_attach+0x68/0x80
[    0.553931]  dev_pm_domain_attach+0x2c/0x60
[    0.553979]  platform_probe+0x4c/0xac
[    0.554028]  really_probe+0xbc/0x2c0
[    0.554070]  __driver_probe_device+0x11c/0x180
[    0.554118]  driver_probe_device+0x3c/0x120
[    0.554164]  __device_attach_driver+0xa4/0x108
[    0.554213]  bus_for_each_drv+0x84/0xe4
[    0.554255]  __device_attach+0x9c/0x1a0
[    0.554299]  device_initial_probe+0x54/0x74
[    0.554347]  __bus_probe_device+0x34/0x9c
[    0.554389]  bus_probe_device_deferred+0x2c/0x78
[    0.554436]  deferred_probe_work_func+0x88/0xc0
[    0.554485]  process_one_work+0x198/0x480
[    0.554535]  worker_thread+0x18c/0x2e8
[    0.554580]  kthread+0x120/0x13c
[    0.554619]  ret_from_fork+0x10/0x20
[    0.554660] ---[ end trace 0000000000000000 ]---

diff --git a/arch/arm64/boot/dts/qcom/sm6350.dtsi b/arch/arm64/boot/dts/qco=
m/sm6350.dtsi
index 3d54b3ad6158..35d722d5ba3a 100644
--- a/arch/arm64/boot/dts/qcom/sm6350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6350.dtsi
@@ -2565,6 +2565,8 @@ camcc: clock-controller@ad00000 {
                        #clock-cells =3D <1>;
                        #reset-cells =3D <1>;
                        #power-domain-cells =3D <1>;
+                       interconnects =3D <&mmss_noc MASTER_CAMNOC_HF QCOM_=
ICC_TAG_ALWAYS
+                                        &clk_virt SLAVE_EBI_CH0 QCOM_ICC_T=
AG_ALWAYS>;
                };
=20
                mdss: display-subsystem@ae00000 {
diff --git a/drivers/clk/qcom/camcc-sm6350.c b/drivers/clk/qcom/camcc-sm635=
0.c
index 9a62228c314c..1cc87b8c4ee3 100644
--- a/drivers/clk/qcom/camcc-sm6350.c
+++ b/drivers/clk/qcom/camcc-sm6350.c
@@ -21,6 +21,11 @@ enum {
        DT_BI_TCXO,
 };
=20
+/* Need to match the order of interconnects in DT binding */
+enum {
+       DT_ICC_TOP_GDSC,
+};
+
 enum {
        P_BI_TCXO,
        P_CAMCC_PLL0_OUT_EVEN,
@@ -1761,6 +1766,8 @@ static struct gdsc titan_top_gdsc =3D {
                .name =3D "titan_top_gdsc",
        },
        .pwrsts =3D PWRSTS_OFF_ON,
+       .needs_icc =3D true,
+       .icc_path_index =3D DT_ICC_TOP_GDSC,
 };
=20
 static struct clk_hw *camcc_sm6350_hws[] =3D {

> Konrad



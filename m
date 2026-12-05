Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468206;
	b=WK769BYJIKmz99vA/7eQwIvzkCCLDtw7nT1m6KNTxDmQn2hYURRx3XNhTLU1IobFz3jG
	 SPgd/ZIGw+cKnlS3y5UJ338DLzD0+8Ij+DNwa2/lJvWlBw0mT6puxw/Jecr3eAGKy8v0U
	 +OcepDtIhZtGNUYobn1qdbvL09VUBXhaGWCeJFd29X4YprFtG3J3MnxTbnr9atH6cbaNg
	 ve987N16FGCpExz+AyIqXAgAJ71BLqjPhM+lv5XBjzOpTxtbiNVssOElM3bregVtroxRx
	 s5f9qYkSDBN2n22wNkZe70mr22UlKyCzS7XyuhpG57EQdc1VJ8fGUkEk7YcC9/LC60w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468206;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SgYWcXwr8O+4jM5CuFLWKHXotYCI/69I1JP7FY8Addo=;
	b=ROu/ceCWyilcL1jUOsloNBSQ4rrWA9+UdW98qJAonck3fgYQYaaHqqCzaYvvwr/igTbr
	 BVKNLjdxyWHemrK1pmtma4nfjNcd/vcsZjaYdGo8Rm4kSeqxq0kYQ06R9Z49lAtaefajO
	 6EIOBgYogwEvRJGGs37wF9WL/+ZUi+jHIYh6aDu0EFNCQiCS4gimzI1Q4+j8fGAHInu04
	 UI3WRv+zpsdzEZTpzLU3aJKIPqFenKkCvaMOhDXtpDR448rj6HavBo8SHb2t7eOBR1Jy2
	 WHYrnVNNMC7s8ZeaLPwFhA69IzhYIiB6LtYw6Ak/3dOaOYpvemXzSywEhtoOSqZkS8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diz8HrNc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CEA606A32F;
	Sat,  5 Dec 2026 10:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diz8HrNc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796468205;
	b=ZlXKmt9gm4MsBwaC3ZGKbrX6gKwMbgIV7A9UgjrThGHS8kynjcdmeDCnF+um1XT7R0he
	 J5jnaLS2JU+OI4FoVaFiEHeaQVxZsB/yQoZti+skL1jfqmOB9vIygNb1EKsoKdvFWiLta
	 O81LbIn6rnMojijZYXapEBnIH+cJNNZPriirqT0H8jS9y0k0DVcHnQHTrlsoNi/nmaY5F
	 YakJ4CZKmqdiiSHgSAYJS1X8DDLSIZqonY2HX2GPAJ7yfmF1IdM3jCeO/Mo1wvjc+/fSk
	 Q34nCdeTwe6nrLqKLuYNZ0PPS/k/pqKPfXPmVY891OplzkPcJfz2+eOsn8kNfoTzLOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SgYWcXwr8O+4jM5CuFLWKHXotYCI/69I1JP7FY8Addo=;
	b=e9bI/oDszReziXGXhx+9RsWYf7yP59SlyK6c1TTdNkJF46vnTEsZNerzB6jzwRW6RgG1
	 Dqp/L4zBLhDtim/Rl97mlayiTYE8pREOne5W2lXayk+xHtHFnU7vGjZ+EgTPDj+Rtv8F8
	 +3fpPi8jdxGWbW+Z9Z3zilSfbrithVJJcMbiumrMaNK3XsBgav2i2N+MoNZzWkzEhShKB
	 L2BZvptjvwl7V4iNWOalIH5s4VQIhFlq4AD8qx81pVDWoPswyZircjBeNXt7av1KEYfG5
	 ssRofcQ9J/7hRhsC2tCTfh64kb6BXLJQt6h0Nl1wlHpw5EAkmfl1ZE50vFW8GSvUf2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B7911F0092B;
	Sat,  5 Dec 2026 10:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468205;
	bh=SgYWcXwr8O+4jM5CuFLWKHXotYCI/69I1JP7FY8Addo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=diz8HrNcoimntssORI/5Eqnui9q6nQBWo5ZXXup7cQix/RetEtWehswunQ71I56Fx
	 6i3tkn3Xku+sl88TrQ/UOfQCMNYDWPo3ebrJet/aMt7GBkq49Mxm4Z72rkziquNhHo
	 m1QgTDMfARzGN1fb8gF5yGRSFYAcc8phyROl7OLXmmmGuQAgOsJoDOs/ZpjqJA/qBz
	 /wUNz8YrNzLYngNGjFL32dLb1idNXEuR5n98g9mZeQEJTPLktAQGXkahfMIIP4U1xS
	 qAFKCddQpQ9L9MsgR3mSjmQyWyl/X17Gpds/+k1D9/x/CLhvZrJFvYxzuh4qQ0OQ5O
	 soYB/sXplE3WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B26D4502C2;
	Sat,  5 Dec 2026 10:56:44 +0000 (UTC)
From: Zhendong Liu via B4 Relay <devnull+yzddmr6.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 18:56:43 +0800
Subject: [PATCH] clk: qcom: dispcc-sm8750: Stop disp_cc_mdss_mdp_clk_src
 from getting parked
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
Message-Id: <20261205-upstream3-dispcc-sm8750-mdp-no-park-v1-1-0747375c5896@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOrtE2sC/z2NwQ6CMBBEf4Xs2Y1QRRt/hXhot6tUbKldMCaEf
 xcw8fhmJm8mEM6eBS7FBJnfXnwfF6h2BVBr4p3Ru4VBlepUqbLGMcmQ2YQDOi+JCCXoc11icAl
 jj8nkDq3VR65crbUiWEwp881/tpfm+mMZ7YNpWNXrwhphtNlEatfof7Lfihf1AenZwTx/AZxh8
 NqxAAAA
X-Change-ID: 20261205-upstream3-dispcc-sm8750-mdp-no-park-bb84e1d5882c
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Junhao Xie <bigfoot@radxa.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zhendong Liu <yzddmr6@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796468203; l=3074;
 i=yzddmr6@gmail.com; s=20261028; h=from:subject:message-id;
 bh=+OsZiTc5oUDFfRmqgqXeYSwU8JD7RhQ++0OXdPWovx0=;
 b=ujbj0RBkL2knq7Z5yC2jPhzzhCNgWxutXpLH3r8m+njXXJi1gdHZYEo0zl62xmShsxJxZSvOY
 jgdUIL+6Q3dCLD2o068uji9D+TeOM2g0eCvl/f97FGRF8sxQ2ulQSad
X-Developer-Key: i=yzddmr6@gmail.com; a=ed25519;
 pk=QLT2mwairk4R38oU379hkHynqjoLrlqd0Cl1ERUqIqY=
X-Endpoint-Received: by B4 Relay for yzddmr6@gmail.com/20261028 with
 auth_id=1489
X-Original-From: Zhendong Liu <yzddmr6@gmail.com>
Reply-To: yzddmr6@gmail.com

From: Junhao Xie <bigfoot@radxa.com>

The bootloader on SM8750 devices can hand over with the display still
scanning out its splash screen, which simple-framebuffer or simpledrm
then keeps showing until the msm driver takes over. clk_rcg2_shared_ops
parks disp_cc_mdss_mdp_clk_src on XO when the clock is registered,
which drops the MDP core clock from 575 MHz (DISP_CC_PLL0) to 19.2 MHz
under the running scanout until a consumer enables the clock again.

On a Xiaomi Pad 8 Pro (dual-DSI DSC panel at 120 Hz), with a
simple-framebuffer node that holds the display clocks and power domains
and without clk_ignore_unused, the INTF1 and INTF2 underrun bits in the
MDP top-level interrupt status were already set at the first readout,
about 6 s after boot, in all six boots checked without this change. In
a boot with the RCG left alone at registration they stayed clear, the
timing engines kept counting at 120 Hz and the RCG kept its 575 MHz
configuration.

The other shared RCGs of this controller (mdss_ahb, mdss_esc0 and
mdss_esc1) already run from XO at handover on this device, so parking
them changes nothing, and they are left as they are.

Switch disp_cc_mdss_mdp_clk_src to clk_rcg2_shared_no_init_park_ops, as
already done for sc8280xp, x1e80100, sm8450, eliza, glymur and sm8250.

Fixes: f1080d8dab0f ("clk: qcom: dispcc-sm8750: Add SM8750 Display clock controller")
Signed-off-by: Junhao Xie <bigfoot@radxa.com>
[Zhendong: dropped the mdss_gdsc change, rewrote the commit message]
Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
---
This is the combined diff of commits 8dfa30816512 and 11463aa75c2e by
Junhao Xie in https://github.com/BigfootACA/linux (branch full-v7.1.3).
It has not been posted before, so I am sending it with his authorship
and his Signed-off-by from those commits; Junhao is on Cc.

The boots were on our downstream SM8750 tablet kernel with dispcc
built in. The register values are read from the MDP top-level
interrupt status (0x3C000300 without the change, 0x28000300 with it)
and the RCG CFG register (0x00100105, DISP_CC_PLL0 divided by 3, as
the bootloader set it). Built with W=1 (arm64 defconfig) on the base
commit below, no new warnings.

I used an AI coding assistant for this work. It ran the tests on the
tablet and drafted the commit message. I have reviewed both.
---
 drivers/clk/qcom/dispcc-sm8750.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sm8750.c b/drivers/clk/qcom/dispcc-sm8750.c
index 3205ce5c1ad9..5e6151de8104 100644
--- a/drivers/clk/qcom/dispcc-sm8750.c
+++ b/drivers/clk/qcom/dispcc-sm8750.c
@@ -697,7 +697,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		 * It is not clear whether such approach should be taken instead
 		 * of manual control.
 		 */
-		.ops = &clk_rcg2_shared_ops,
+		.ops = &clk_rcg2_shared_no_init_park_ops,
 	},
 };
 

---
base-commit: 4c2e4f42d53e425b90f07dc4c78e7b89aa2e0081
change-id: 20261205-upstream3-dispcc-sm8750-mdp-no-park-bb84e1d5882c

Best regards,
--  
Zhendong Liu <yzddmr6@gmail.com>



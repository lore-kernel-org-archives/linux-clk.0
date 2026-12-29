Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506122;
	b=VYpoIvbi2U2+GH9f7XJz1CJIfqNV1iFm/UEl6140p3LjK/RCpAnV+wcp3YNN9NamCkjs
	 LBIvB7s66lIsYHAHy2xqn/WHyxmIZuGKg8XwHu9wLM0Bw5R0MtGpzivo2/BAjVd14G6OR
	 5shDbzWBdw2DZPJbA4HuTVutQFiiOHJShZh8R0WCueEXZfIrn8oIyxyS4niwL4DJ97mUn
	 1tmM1XSvPG4VhNuO0P7lBrGGosEEJQvV7/GfkeXVUTVv9lJikbIUteeCOR9pVNGzj8MI9
	 gpEHhcBnp+8GvDGoU9y3InanUuBQUDdx7zZviSwaAUfarPXsfL1ac4Ur1C54Ul5X2Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
	b=IvQJw7bxk27t96oPLHe2xkx5inQccWH0kjvwxmFT1akIdBsjnIa7qxhI+DR3YaMm0nWC
	 POTB09WMOF6xOUBZow7uAZQolkqeRskRoAlBafJGqkeNVOY91Wmz7UkptGc7QHA4cRZdj
	 woMdNbPJl06YHRAPbSQp6uoQ4eXfV673jhfrcGrSbJJMHAHI2fe4qopBkxk9FfxP5AX04
	 kHoqz1AIncRSataGyuOeTDE07qKlwB0m5s/tZ/V8xi6qLzngQZleuG31KJUETtOWJtcZH
	 YSYcjKub3xuWHPdpmSpwIxHb1Osh0toDGhZvDNuPd8+ASB7sb/w4DwGZvrsdrK0zSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iQHZNy/M";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C0D60A382E
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C0D60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQHZNy/M
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-721abbc688fso1746689eaf.3
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 17:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506121; x=1799110921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=iQHZNy/MPLlZBf+30CPaxJ7Sh/cA2+bs6hQenrfX60QE6xh4faTQMlK6MVM4dHsxzW
         WLfKt2DXlKT3ffGk1Oph8Ng2P+s1xuc87bAWMABQTmKUEFeIMdHEDGxPOz25Vl957FKB
         ZHwHikq3TlWiYhmM80NIliUUlK8jxT9XXBKmBaLtWB9o+eC+MO5ADJC12UUBD1prXrH9
         sGVXHtmdVDpt8xdOEpIFTKcNG7G9s67o9zbLrHf5JPlUuJGl5kq+LkSJnmNlzRjUsBxj
         HkLtFJlHB78t3+jSGCqpDhOBz53cBP7dg5xqMx2wQR/mUAKkTbmXwG1N1vK06bJtiGXC
         A7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506121; x=1799110921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=M4oJKnslfHxUhFYX9SPz2wXnwi2gDkk//Y05yjyJjl8V/Fqg9S0UNj7QmHJhRzPhti
         sviW4B96uqhQV35Py6t882Hw9T/AlxkxwJqtrHHqFEUBBl4+mURlU5QRjiE1tdGTXpg8
         Bth5CQ5LYtUKkt17Z10Ps5r53Z/oP4qD64uOB5W9gbzEFXo1v6q65/lKSxsLpRAfsumQ
         M7VZX5Ie9lCe7oCa+yYGyyYS/LlnILHHLjv/bXxb+UuKgmDBCZRsuKG+GlftEmttn1dA
         qX4ZMRQCOB7ubRaInIx9kXj36WScBYqg/KrfWGx9ix5js4RDMgIv8blca2Qgxjd3VA0C
         XmPw==
X-Gm-Message-State: AB4q+uF5ScAQa8zPkRUAy14WhpzJaXwuhgNOVMeu5XiLaFHfNjKCAnSf
	pq29DF867mdkQOZxVvh0l69S2CRl0xGFKfoMV0LqWcuxQ9OuZ/RrMmPq
X-Gm-Gg: AZFdTZdI1p74cotPW/up+PIE1LKRR9ZQXdOFfG+n/Xa/bTUj4v1S03ajcLEhOBVSlDl
	U3FleiC9R1f762AwxivFdbPRW0ValamUVbhqrkTDk8mjzh4a8/Us8kr2OhLnyVj+Th3Icf3nlKu
	rtyByGF5p2A4tHrIylRuN7gvaccE3FLhn9idbXXmd+25v2n4H8MNJymc1Y8qOYlg7NbdfLV4/hv
	RCaQFIkiEDUQzM/Vkz709UGRom4PWUCz8j5kGowdRBJjiMHQtBDejMrKsB2w9tdKHT2AtD+dU67
	KuLsz1A9muQvcnthYkqFagtwBDX5wXtNOsD9BRwQa+XceZe2Xn3WeLN7pt8SAF87ahEfuulFfhN
	bSl/RjOc4o+gVFagxLJbuzMxQbjN4lYsy5uKnJCqLaRGSY1TPfETFrNNOXNmuC5K6e//ss0iTWd
	nxq2N4Y6t3y8kVU5I6XlzJDztfBwUScwzqMeEz16kIO5G8GC6RT64jsF/p+7XwgJ9Jk3y+1ijP1
	zoj2bILssid9wUijz3cqNUNbYMJwI9CDE0nMPdLebPwpytEMesGd4DMiP4rfbaRb7bPsJ3JQrXL
	VKUQ/+ZFqaELzlHLrYnUtUC/XYpc4IFqiKlEggSuNUOl2W+kKyV9tpHaWYOgyGie/mrWzqXvd96
	bWExqVxV3et9G/EmsmGMfHl7O8YNiMXyVk5VOr6RC8xdePAFg6RKESO9E5J0WRfk64anfjduu+l
	yiErM1N+mjx6Ki4S7FHgnLi+B7LEgsfpxP0MDz9yiUr0fddeNdAI4jbcAh6lifOwfUXsliPebcu
	8mu
X-Received: by 2002:a05:6820:2d04:b0:735:54d6:b651 with SMTP id 006d021491bc7-73abcd629f1mr15426189eaf.7.1798506120779;
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:29 -0700
Subject: [PATCH v6 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-22-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers, before resuming the controller. Let a
sleepable transfer wait until completion rather than exhausting the
I2C core's immediate retries. Bound that wait by the adapter timeout,
including repeated changes that win admission before the transfer.
Atomic transfers still return -EAGAIN without touching the controller.

Release the reservation and wake waiters after a failed PRE or after
the matching POST or ABORT finishes updating the dividers. This relies
on the clock core completing preparations even when a parent change is
vetoed or the rate stays unchanged.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 55 ++++++++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 10 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index a7d6b7d81959..ec06d801defe 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/of.h>
@@ -18,6 +19,7 @@
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
+#include <linux/wait.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -185,6 +187,8 @@ enum cdns_i2c_slave_state {
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @clk_update_pending:	Cached dividers to install after the master transfer
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
+ * @clk_wait:		Wait for a pending clock change before starting a transfer
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -220,6 +224,8 @@ struct cdns_i2c {
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
 	bool clk_update_pending;
+	bool clk_change_pending;
+	wait_queue_head_t clk_wait;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -320,7 +326,8 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 
 static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 {
-	guard(raw_spinlock_irqsave)(&id->clk_lock);
+	unsigned long deadline = jiffies + id->adap.timeout;
+	unsigned long now;
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Switching from slave to master requires a sleepable settling delay. */
@@ -328,11 +335,31 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 		return -EAGAIN;
 #endif
 
-	if (id->xfer_active)
-		return -EAGAIN;
+	for (;;) {
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (id->xfer_active)
+				return -EAGAIN;
+			if (!id->clk_change_pending) {
+				id->xfer_active = true;
+				return 0;
+			}
+		}
 
-	id->xfer_active = true;
-	return 0;
+		if (atomic)
+			return -EAGAIN;
+		now = jiffies;
+		if (time_after_eq(now, deadline) ||
+		    !wait_event_timeout(id->clk_wait,
+					!READ_ONCE(id->clk_change_pending), deadline - now))
+			return -ETIMEDOUT;
+	}
+}
+
+static void cdns_i2c_finish_clk_change(struct cdns_i2c *id)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+		id->clk_change_pending = false;
+	wake_up_all(&id->clk_wait);
 }
 
 /* clk_lock protects cached dividers and every idle-time divider write. */
@@ -1470,6 +1497,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1478,6 +1506,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
 			clk_notifier_complete(&id->clk_guard, ndata);
+			cdns_i2c_finish_clk_change(id);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
@@ -1486,14 +1515,19 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
+			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;
@@ -1673,6 +1707,7 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	cdns_i2c_detect_transfer_size(id);
 
 	raw_spin_lock_init(&id->clk_lock);
+	init_waitqueue_head(&id->clk_wait);
 	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
 	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
 	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {

-- 
2.53.0


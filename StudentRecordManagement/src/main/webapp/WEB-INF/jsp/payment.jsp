<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Checkout</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        body { background: #f3f4f6; display: flex; align-items: center; justify-content: center; min-height: 100vh; font-family: 'Inter', sans-serif; }
        .checkout-box { background: white; width: 450px; border-radius: 16px; padding: 40px; box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1); }
        .checkout-header { text-align: center; margin-bottom: 30px; }
        .checkout-header h2 { margin: 0; color: #1f2937; margin-bottom: 5px; }
        .amount { font-size: 2.5rem; color: #10b981; font-weight: 700; margin: 20px 0; }
        .form-control { border: 1px solid #ddd; background: #f9fafb; margin-bottom: 15px; }
        .card-row { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
    </style>
</head>
<body>

    <div class="checkout-box">
        <div class="checkout-header">
            <h2>Secure Checkout</h2>
            <p style="color: #6b7280; font-size: 0.9rem;">You are purchasing <strong>${course.name}</strong></p>
            <div class="amount">₹${course.fee}</div>
        </div>

        <form action="${pageContext.request.contextPath}/student/pay" method="post">
            <input type="hidden" name="courseId" value="${course.id}">
            
            <label style="font-size: 0.85rem; color: #4b5563; font-weight: 600; margin-bottom: 5px; display: block;">CARD NUMBER</label>
            <input type="text" class="form-control" placeholder="0000 0000 0000 0000" maxlength="19" required>
            
            <div class="card-row">
                <div>
                    <label style="font-size: 0.85rem; color: #4b5563; font-weight: 600; margin-bottom: 5px; display: block;">EXPIRY DATE</label>
                    <input type="text" class="form-control" placeholder="MM/YY" maxlength="5" required>
                </div>
                <div>
                    <label style="font-size: 0.85rem; color: #4b5563; font-weight: 600; margin-bottom: 5px; display: block;">CVV</label>
                    <input type="password" class="form-control" placeholder="123" maxlength="3" required>
                </div>
            </div>
            
            <label style="font-size: 0.85rem; color: #4b5563; font-weight: 600; margin-bottom: 5px; display: block;">CARDHOLDER NAME</label>
            <input type="text" class="form-control" placeholder="John Doe" required>

            <button type="submit" class="btn" style="width: 100%; padding: 15px; font-size: 1.1rem; background: #10b981; color: white; border: none; margin-top: 15px;">
                Pay ₹${course.fee} Securely
            </button>
            <div style="text-align: center; margin-top: 15px;">
                <a href="${pageContext.request.contextPath}/student/courses" style="color: #6b7280; text-decoration: none; font-size: 0.9rem;">Cancel transaction</a>
            </div>
        </form>
    </div>

</body>
</html>

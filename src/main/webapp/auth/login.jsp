<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="header.jsp" />
<div class="login-container">
  <div class="login-box">
  
    <div class="login-title">
      ログイン
    </div>

    <div class="login-body">
      <form action="LoginExecute.action" method="post">

        <div>
          <label for="id"></label><br>
          <input
            type="text"
            id="id"
            name="id"
            maxlength="10"
            placeholder="ID"
            required
            style="ime-mode: inactive;"
          >
        </div>

        <br>

        <div>
          <label for="password"></label><br>
          <input
            type="password"
            id="password"
            name="password"
            maxlength="30"
            placeholder="パスワード"
            required
            style="ime-mode: inactive;"
          >
        </div>

        <div class="login-option">
          <input type="checkbox" id="chk_d_ps">
          <label for="chk_d_ps">パスワードを表示</label>
        </div>

        <br>

        <button type="submit" class="login-btn">
          ログイン
        </button>

      </form>

      <c:if test="${not empty message}">
        <p class="error">${message}</p>
      </c:if>
    </div>
  </div>
</div>
<div class="footer">
        © 2023 TIC<br>
        大原学園
      </div>

<script>
  const chk = document.getElementById('chk_d_ps');
  const pwd = document.getElementById('password');

  chk.addEventListener('change', function () {
    pwd.type = this.checked ? 'text' : 'password';
  });
</script>
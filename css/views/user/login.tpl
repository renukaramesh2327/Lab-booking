{include file="global/header.tpl"}
	<div class="login-container">
		<div class="error" style="{if $error}display:block;{else}display:none;{/if}color:red;">
			<span>{$error}</span><br clear="all"/>
		</div>
		
        <form id="loginForm" action="login" method="post">
            <table style="padding-left: 2px; font-size: 18px;border-collapse:inherit;border-spacing:5px;">
				<tr><td colspan="2"></td></tr>
				<tr>
					<td><label for="username">USER NAME:</label></td>
					<td><input type="text" name="username" id="username" value="" size="30" required/></td>
				</tr>
				<tr>
					<td><label for="password">PASSWORD:</td>
					<td><input type="password" name="password" id="password" size="30" required/></td>
				</tr>
				<tr>
					<td colspan="2" align="center"><input type="submit" value="SUBMIT" class="button-style" onclick="return validateLogin();"/></td>
				</tr>
				<tr><td colspan="2"></td></tr>
				<tr><td colspan="2"></td></tr>
		</table>		
		<div style="font-size:18px;">
            <span>Have Not Registered already?  <a href="register">Sign Up</a></span>
        </div>    
     </form>
    </div>
{include file="global/footer.tpl"}
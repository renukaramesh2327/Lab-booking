{include file="global/header.tpl"}
    <div class="container">
       
		<div class="error" style="{if $error}display:block;{else}display:none;{/if}color:red;">
			<span>{$error}</span><br clear="all"/>
		</div>
        <form id="register" action="register" method="post">
        <table style="padding-left: 2px; font-size: 15px;border-collapse:inherit;border-spacing:5px;">
        <tr>
            <td><label for="name">NAME:</label></td>
            <td><input type="text" id="name" name="name" required></td>
		</tr>
        <tr>
            <td>   <label for="password">PASSWORD:</label></td>
            <td><input type="password" id="password" name="password" required></td>
		</tr>
        <tr>
            <td>    <label for="confirm-password">CONFIRM PASSWORD:</label></td>
            <td><input type="password" id="confirmPassword" name="confirmPassword" required></td>
		</tr>
		<tr>
            <td COLSPAN="2"><input type="submit" value="Sign Up" class="button-style" onclick="return validatePass();"/></td><td></td>
        </tr> 	
		<tr><td colspan="2"></td></tr>
				<tr><td colspan="2"></td></tr>
		</table>		
		<div style="font-size:18px;"><span>Already have an account? <a href="login">Log In</a></span></div>
		
        </form>
        
    </div>
{include file="global/footer.tpl"}
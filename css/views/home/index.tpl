{include file="global/header.tpl"}

<div id="page" class="order-main">
  <div id="errMessage" style="display:none;"></div>
   <div id="content" style="position: absolute; top: 100px;">

	<div id="main-content">
		
		<p> To Book lab User needs to Login/Sign Up</p>
	</div>
	<div id="nav">
	{if empty($smarty.session.user_id)}
		Not a User?    <a href="register">Sign Up</a> <br> 
		Already User	<a href="login">Login</a>
	{else}
		Book the Lab <a href="/lab/">Book Lab </a>
	{/if}
	</div>
</div>

</div>

</body>
</html>
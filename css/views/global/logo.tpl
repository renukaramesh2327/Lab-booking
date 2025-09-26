<nav class="navbar bg-body-tertiary">
      <div class="container-fluid">
       <a class="navbar-brand" href="https://www.srmist.edu.in/">
	<img width="110px" height="81px" src="/css/images/srmLogo1.png" class="d-inline-block align-text-top"></a>
       {if $loggedIn} <span aria-hidden="true"> <a href="/user/logout">Sign Out</a></span>{/if}
      </div>
    </nav>
<h2 {if $title == "Login" || $title == "Sign Up"}align="left"{else}align="center"{/if}>{$heading}</h2></li>




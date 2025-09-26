<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN""http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html>
<head>
  <meta http-equiv="content-type" content="text/html; charset=UTF-8" />
  <title>College Lab Booking System</title>
  
 <!-- JS for jQuery -->
<script src="/js/jquery.min.js"></script>

<!-- bootstrap css and js -->
<link rel="stylesheet" href="/css/bootstrap.min.css"/>

<!-- JS for date format -->
<script src="/js/moment.min.js"></script>

<!-- CSS or full calender -->
<link href="/css/fullcalendar.min.css" rel="stylesheet" />

<!-- JS for bootstrap &&full calender -->
<script src="/js/fullcalendar.min.js"></script>
<script src="/js/bootstrap.min.js"></script>

<style>
html, body {
  margin: 0;
  padding: 0;
  font-family: "Lucida Grande",Helvetica,Arial,Verdana,sans-serif;
  font-size: 14px;
  line-height: 4.43em;
}

#calendar {
  max-width: 900px;
  margin: 40px auto;
}

.fc button {
height: 3em;
}
</style>
</head>
<body>
<div class="container">
	<div class="row">
		<div class="col-lg-12">
		{include file="global/logo.tpl"}
			<div id="calendar"></div>
		</div>
	</div>
</div>
<!-- Start popup dialog box -->
<div class="modal fade" id="event_entry_modal" tabindex="-1" role="dialog" aria-labelledby="modalLabel" aria-hidden="true">
	<div class="modal-dialog modal-md" role="document">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="modalLabel">Add/Edit New Booking</h5>
				<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">×</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="img-container">
					<div class="row">
						<div class="col-sm-12">  
							<div class="form-group">
							  <label for="event_name">Booking Detail</label>
							  <input type="text" name="event_name" id="event_name" class="form-control" placeholder="Enter your event name">
							  <input type="hidden" name="event_id" id="event_id" class="form-control" value="" readonly>
							  <input type="hidden" name="event_user_id" id="event_user_id" class="form-control" value="" readonly>
							</div>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-12">  
							<div class="form-group">
							  <label for="lab_type">Lab</label>
							  <select id="event_labTypes" name="event_labTypes" required>
								{html_options options=$labTypes selected=$labType}
							</select>
							</div>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-6">  
							<div class="form-group">
							  <label for="event_start_date">Event start</label>
							  <input type="text" name="event_start_date" id="event_start_date" class="form-control" placeholder="Event start date" readonly>
							  <!--input type="time" name="event_start_time" id="event_start_time" class="form-control" placeholder="Event start time" -->
							 </div>
						</div>
						<div class="col-sm-6">  
							<div class="form-group">
							  <label for="event_end_date">Event end</label>
							  <input type="text" name="event_end_date" id="event_end_date" class="form-control" placeholder="Event end date" readonly>
							  <!--input type="time" name="event_end_time" id="event_end_time" class="form-control" placeholder="Event end time" -->
							</div>
						</div>
					</div>
				</div>
			</div>
			<div class="modal-footer" id="modal-footer">
				<button type="button" class="btn btn-primary" id="save_event_btn" onclick="save_event()">Save Event</button>
			</div>
		</div>
	</div>
</div>
<!-- End popup dialog box -->

</body>
{literal}
<script>
$(document).ready(function() {
	var labTypeId = '{/literal}{$labTypeId}{literal}';
	var sessUid = {/literal}{$smarty.session.user_id}{literal};
	display_events(labTypeId);
}); //end document.ready block


//Displays all lab booking details
function display_events(labTypeId, refreshEvents = 0) {
	var bookedData = new Array();
	var labTypeId = $('#data_source').val();
	var sessUid = {/literal}{$smarty.session.user_id}{literal};
	//Make call to fetch lab booking details
	$.ajax({
		url: '/lab/displayEvents/',  
		dataType: 'json',
		success: function (response) {
		var result=response.data;
		$.each(result, function (i, item) {
			bookedData.push({
				event_id: result[i].id,
				title: result[i].title,
				start: result[i].start,
				end: result[i].end,
				color: result[i].color,
				parentId: result[i].parentId,
				description:result[i].description,
				labTypeName:result[i].labTypeName,
				userId:result[i].userId
			});
		})
		var calendar = $('#calendar').fullCalendar({
			  headerToolbar: {
				left: 'prev,next',
				center: 'title',
				right: 'timeGridWeek' 
			  },
			events: bookedData, 
			defaultView: 'agendaWeek',
			weekends: false,
			initialDate: new Date(Date.UTC(2024, 10, 11)),
			businessHours: {
			  // days of week. an array of zero-based day of week integers (0=Sunday)
			  dow: [ 1, 2, 3, 4, 5], // Monday - Thursday
			  start: '08:00', // 8am
			  end: '18:00' // 6pm
			},
			allDaySlot: false,
			slotEventOverlap: false,
			slotDuration: '00:50:00', //set to 50 minutes for one period
			minTime: '08:30:00',   // 8.30am
			maxTime: '16:30:00',   // 4.30pm
			timeZone: 'local',
			selectable: true,
			selectHelper: true,
			select: function(start, end) {
					var ltId = $('#data_source').val();//alert(ltId);
					$('#event_start_date').val(start.toISOString());
					$('#event_end_date').val(end.toISOString());
					$('#event_lab_type').val(ltId);
					$('#event_entry_modal').modal('show');
				},
			editable: true,
			eventDrop: function(event, delta, revertFunc) {
					$('#event_start_date').val(event.start.toISOString());
					$('#event_id').val(event.event_id);
					$('#event_name').val(event.title);
					$('#event_user_id').val(event.userId);
					$('#event_labTypes').val(event.parentId);
					$('#event_end_date').val(event.end.toISOString());
					console.log(event.event_id + " was dropped on " + event.start.toISOString());
					
					if(sessUid==event.userId)
					{
						if (!confirm("Are you sure about this change?")) {
						  revertFunc();
						}
						else{
							$('#event_entry_modal').modal('show');
							if(sessUid!=event.userId)
							{
								$("#save_event_btn").attr("disabled", "disabled");
							}else{
								$("#save_event_btn").removeAttr("disabled");
							}
						}
					}
					else
					{
						alert("You do not have authorization to edit this booked lab.");
						revertFunc();
					}
				},
			eventRender: function(event, element, view) { 
				element.bind('click', function() {
						$('#event_start_date').val(event.start.toISOString());
						$('#event_id').val(event.event_id);
						$('#event_name').val(event.title);
						$('#event_user_id').val(event.userId);
						$('#event_labTypes').val(event.parentId);
						$('#event_end_date').val(event.end.toISOString());
						
						if(sessUid==event.userId)
						{
							if (!confirm("Are you sure, you want to edit booking details?")) {
							  $('#event_entry_modal').modal('hide');
							}
							else
							{
								$('#event_entry_modal').modal('show');
							}
						}
						else{
							alert("You do not have authorization to edit this booked lab.");
						}
						
					});
			  },
			eventResize: function(event, delta, revertFunc) {
			   $('#event_start_date').val(event.start.toISOString());
				$('#event_id').val(event.event_id);
				$('#event_name').val(event.title);
				$('#event_user_id').val(event.userId);
				$('#event_labTypes').val(event.parentId);
				$('#event_end_date').val(event.end.toISOString());
				console.log(event.event_id + " is resized to " + event.start.toISOString());
				if(sessUid==event.userId)
				{
					if (!confirm("Are you sure about this time change?")) {
						revertFunc();
					}
					else
					{
						$('#event_entry_modal').modal('show');
					}
				}
				else{
					alert("You do not have authorization to edit this booked lab.");
					revertFunc();
				}
				
			},
			eventAfterRender: function(event, element){
				contentText = "<span>"+event.labTypeName+"</span><br/>";
				contentText += "<span>"+event.description+"</span>";
				element.find('.fc-title').after(contentText);
			},
			eventMouseover: function(event, element, view) { 
				var tooltip = '<div class="tooltipevent" style="width:300px;height:170px;word-wrap: break-word;background:#FFF8DC;border: 2px solid #000;position:absolute;z-index:10001;">';
				tooltip += event.title + "<br/><span>"+event.labTypeName+"</span>";
				tooltip += "<span>"+event.description+"</span></div>";
				 $("body").append(tooltip);
				$(this).mouseover(function(e) {
					$(this).css('z-index', 10000);
					$('.tooltipevent').fadeIn('500');
					$('.tooltipevent').fadeTo('10', 1.9);
				}).mousemove(function(e) {
					$('.tooltipevent').css('top', e.pageY + 10);
					$('.tooltipevent').css('left', e.pageX + 20);
				});
			},

			eventMouseout: function(calEvent, jsEvent) {
				 $(this).css('z-index', 8);
				 $('.tooltipevent').remove();
			}
			}); //end fullCalendar block	
		  },//end success block
		  error: function (xhr, status) {
			alert(xhr.statusText);
		  }
	});//end ajax block	
}

//Save the new/old lab booking details in DB
function save_event()
{
	var sessUid = {/literal}{$smarty.session.user_id}{literal};
	var event_name=$("#event_name").val();
	var event_id=$("#event_id").val();
	var user_id=$("#event_user_id").val();
	var event_start_date=$("#event_start_date").val();
	var event_end_date=$("#event_end_date").val();
	var event_lab_type=$("#event_labTypes").val();
	
	if(user_id != sessUid)
	{
		alert("You do not have authorization to edit this booked lab.");
		return false;
	}
	
	if(event_name=="" || event_start_date=="" || event_end_date=="")
	{
		alert("Please enter all required details.");
		return false;
	}
	
	//Make call to save lab booking details
	$.ajax({
	 url:"/lab/saveEvent/",
	 type:"POST",
	 dataType: 'json',
	 data: {bookedTitle:event_name,startBooking:event_start_date,endBooking:event_end_date, labTypeId:event_lab_type, bookedId:event_id},
	 success:function(response){
	   $('#event_entry_modal').modal('hide');  
	   if(response.status == true)
	   {
		alert(response.msg);
		location.reload();
	   }
	   else
	   {
		 alert(response.msg);
	   }
	  },
	  error: function (xhr, status) {
	  console.log('ajax error = ' + xhr.statusText);
	  alert(xhr.statusText);
	  }
	});    
	return false;
}
</script>
{/literal}
</html> 
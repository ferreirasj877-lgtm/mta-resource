$(() => {
    let blocked = false
    let list = []

    window.addEventListener("message",function(event){
        switch(event.data.action){
            case 'notify':
                addNotification(event.data.data)
            break

            case 'showAll':
                if (list.length > 0) {
                    showLast()
                }
            break
        }
    })

    document.onkeyup = function(data){
        if (data.which == 27){
            hideAll()
        }
    }

    $(document).on("click",".notify-button",function(){
        $.post("http://vrp_notifypush/setWay",JSON.stringify({ x: $(this).attr("data-x"), y: $(this).attr("data-y") }))
    })

    const hideAll = () => {
        blocked = false
        $(".notifications").css("overflow","hidden")
        $(".notifications").html("")
    }

    const addNotification = data => {
        if (list.length > 9) list.shift()

				const html = `${data.code === "QRT" ? `<div class="notification">` : `<div class="notification">`}
					<div class="content">
						${data.code === undefined ? "" : `<div class="code">${data.code}</div>`}
						<div class="titulo">${data.title}</div>
						${data.street === undefined ? "" : `<div class="content-line"><i class="fas fa-street-view icon"></i>  ${data.street}</div>`}
						${data.criminal === undefined ? "" : `<div class="content-line"><i class="fas fa-user-ninja icon"></i>  ${data.criminal}</div>`}
						${data.name === undefined ? "" : `<div class="content-line"><i class="fas fa-user icon"></i>  ${data.name}</div>`}
						${data.vehicle === undefined ? "" : `<div class="content-line"><i class="fas fa-car icon"></i>  ${data.vehicle}</div>`}
						${data.time === undefined ? "" : `<div class="content-line"><i class="fas fa-clock icon"></i>  ${data.time}</div>`}
					</div>

					<div class="buttons">
						<div class="chamados" id="loc" data-x="${data.x}" data-y="${data.y}"><i class="fas fa-map-marker-alt fa-lg"></i><div class="tooltip">Localizacao</div></div>
						${data.phone === undefined ? "" : `<div class="chamados" id="phone" data-phone="${data.phone}"><i class="fas fa-phone-alt"></i><div class="tooltip">Numero</div></div>`}
						<div class="chamados" id="removeDiv">
							<i class="fas fa-times"></i>
							<div class="tooltip">Excluir</div>
						</div>
					</div>

					${data.text === undefined ? "" : `<div class="texto">${data.text}</div>`}
				</div>`

				list.push(html)

        if (!blocked){
            $(html).prependTo(".notifications")
            .hide()
            .show("slide", { direction: "right" }, 250)
            .delay(5000)
            .hide("slide", { direction: "right" }, 250)
        }
    }

    const showLast = () => {
        hideAll()
        blocked = true

        $(".notifications").css("overflow-y", "scroll")
        for (i in list) {
            $(list[i]).prependTo(".notifications")
        }
    }
})
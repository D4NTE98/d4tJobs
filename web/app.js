const app = document.getElementById('app')
const jobsBox = document.getElementById('jobs')
const activeBox = document.getElementById('active')
const statsBox = document.getElementById('stats')

let jobs = {}
let active = null
let data = null

function post(name, body) {
    if (typeof GetParentResourceName !== 'function') {
        console.log(name, body || {})
        return
    }

    fetch(`https://${GetParentResourceName()}/${name}`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8'
        },
        body: JSON.stringify(body || {})
    })
}

function renderJobs() {
    jobsBox.innerHTML = ''

    Object.entries(jobs).forEach(([id, job]) => {
        const card = document.createElement('div')
        card.className = 'job'
        card.innerHTML = `<strong>${job.label}</strong><p>${job.description}</p><button>Start Job</button>`

        card.querySelector('button').addEventListener('click', () => {
            post('startJob', {
                job: id
            })
        })

        jobsBox.appendChild(card)
    })
}

function renderActive() {
    if (!active || !data) {
        activeBox.textContent = 'No active job'
        return
    }

    activeBox.innerHTML = `<strong>${jobs[active]?.label || active}</strong><span>Completed: ${data.progress || 0} · Earned: $${data.earned || 0}</span><button id="stopJob">Stop Job</button>`

    document.getElementById('stopJob').addEventListener('click', () => {
        post('stopJob')
    })
}

function renderStats(stats) {
    statsBox.innerHTML = ''

    ;(stats || []).forEach(row => {
        const div = document.createElement('div')
        div.innerHTML = `<span>${jobs[row.job]?.label || row.job}</span><b>$${row.earned}</b>`
        statsBox.appendChild(div)
    })
}

document.getElementById('close').addEventListener('click', () => {
    app.classList.add('hidden')
    post('close')
})

window.addEventListener('message', event => {
    const message = event.data

    if (message.action === 'open') {
        jobs = message.jobs || {}
        active = message.active
        data = message.data
        app.classList.remove('hidden')
        renderJobs()
        renderActive()
    }

    if (message.action === 'close') {
        app.classList.add('hidden')
    }

    if (message.action === 'jobUpdate') {
        active = message.active
        data = message.data
        renderActive()
    }

    if (message.action === 'stats') {
        renderStats(message.stats)
    }

    if (message.action === 'notify') {
        console.log(message.message)
    }
})

from fastapi import FastAPI
app=FastAPI(title='agentik')
@app.get('/api/health')
def h(): return {'status':'ok','node':'agentik'}

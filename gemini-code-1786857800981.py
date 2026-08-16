# Exemplo de Event Bus para processamento assíncrono
def emit_event(event_type, entity_id, payload):
    event_data = {
        "event_type": event_type,
        "entity_id": entity_id,
        "payload": payload,
        "occurred_at": datetime.now()
    }
    # Log e despacho para workers
    db.execute("INSERT INTO events (type, entity_id, payload) VALUES (?, ?, ?)", 
               (event_type, entity_id, json.dumps(payload)))
    print(f"Evento {event_type} disparado para {entity_id}")

# Exemplo de Handler: Ao receber movimentação, checar prazo
def handle_movement_imported(movement):
    if "prazo" in movement.descricao.lower():
        create_task(movement.process_id, "Revisar Prazo", due_at=calculate_deadline())
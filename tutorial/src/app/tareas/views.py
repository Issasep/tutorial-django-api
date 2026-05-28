import json
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from .models import Tarea


def tarea_a_dict(tarea):
    """Convierte un objeto Tarea a diccionario para retornarlo como JSON."""
    return {
        "id":          tarea.id,
        "titulo":      tarea.titulo,
        "descripcion": tarea.descripcion,
        "completada":  tarea.completada,
        "creada_en":   tarea.creada_en.isoformat(),
    }


@csrf_exempt
def lista_tareas(request):
    """GET /api/tareas/  →  lista todas las tareas
       POST /api/tareas/ →  crea una nueva tarea"""

    if request.method == "GET":
        tareas = Tarea.objects.all()
        return JsonResponse([tarea_a_dict(t) for t in tareas], safe=False)

    elif request.method == "POST":
        data  = json.loads(request.body)
        tarea = Tarea.objects.create(
            titulo      = data["titulo"],
            descripcion = data.get("descripcion", ""),
            completada  = data.get("completada", False),
        )
        return JsonResponse(tarea_a_dict(tarea), status=201)


@csrf_exempt
def detalle_tarea(request, id):
    """GET    /api/tareas/{id}/ →  retorna una tarea
       PUT    /api/tareas/{id}/ →  actualiza una tarea
       DELETE /api/tareas/{id}/ →  elimina una tarea"""

    try:
        tarea = Tarea.objects.get(id=id)
    except Tarea.DoesNotExist:
        return JsonResponse({"error": "Tarea no encontrada"}, status=404)

    if request.method == "GET":
        return JsonResponse(tarea_a_dict(tarea))

    elif request.method == "PUT":
        data          = json.loads(request.body)
        tarea.titulo      = data.get("titulo",      tarea.titulo)
        tarea.descripcion = data.get("descripcion", tarea.descripcion)
        tarea.completada  = data.get("completada",  tarea.completada)
        tarea.save()
        return JsonResponse(tarea_a_dict(tarea))

    elif request.method == "DELETE":
        tarea.delete()
        return JsonResponse({"mensaje": "Tarea eliminada correctamente"}, status=200)
    
    

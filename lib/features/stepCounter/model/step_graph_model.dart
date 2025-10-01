class GraphResponse {
  final String status;
  final String message;
  final GraphData? data;

  GraphResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory GraphResponse.fromJson(Map<String, dynamic> json) {
    return GraphResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null ? GraphData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class GraphData {
  final List<GraphItem> graph;
  final String todaySteps;
  final String targetSteps;

  GraphData({
    required this.graph,
    required this.todaySteps,
    required this.targetSteps,
  });

  factory GraphData.fromJson(Map<String, dynamic> json) {
    return GraphData(
      graph: (json['graph'] as List<dynamic>?)
          ?.map((e) => GraphItem.fromJson(e))
          .toList() ??
          [],
      todaySteps: json['todaySteps'] ?? '',
      targetSteps: json['targetSteps'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'graph': graph.map((e) => e.toJson()).toList(),
      'todaySteps': todaySteps,
      'targetSteps': targetSteps,
    };
  }
}

class GraphItem {
  final String date;
  final String steps;

  GraphItem({
    required this.date,
    required this.steps,
  });

  factory GraphItem.fromJson(Map<String, dynamic> json) {
    return GraphItem(
      date: json['date'] ?? '',
      steps: json['steps'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'steps': steps,
    };
  }
}

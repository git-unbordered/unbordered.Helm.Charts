{{- define "unbordered-service.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "unbordered-service.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{- define "unbordered-service.labels" -}}
app.kubernetes.io/name: {{ include "unbordered-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app: {{ include "unbordered-service.fullname" . }}
{{- end -}}

{{- define "unbordered-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "unbordered-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app: {{ include "unbordered-service.fullname" . }}
{{- end -}}

{{- define "unbordered-service.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "unbordered-service.fullname" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}

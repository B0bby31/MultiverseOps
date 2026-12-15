{{- $ver := default (trimPrefix "v" .TalosVersion) .Node.RuntimeData.TalosVersion }}
{{- if semverCompare ">= 1.14.0-0" $ver }}
apiVersion: v1alpha1
kind: UnattendedInstallConfig
provisioning:
  diskSelector:
    match: disk.dev_path == "{{ .Node.Data.installDisk }}"
  wipe: false
{{- else }}
machine:
  install:
    disk: {{ .Node.Data.installDisk }}
{{- end }}
